//
//  OCCore+ItemPolicies.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 10.07.19.
//  Copyright © 2019 ownCloud GmbH. All rights reserved.
//

/*
 * Copyright (C) 2026, ownCloud GmbH.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 */

#import "OCCore+ItemPolicies.h"
#import "OCCore+Internal.h"
#import "OCQueryCondition+Item.h"
#import "OCQueryCondition+SQLBuilder.h"
#import "OCItemPolicyProcessor.h"
#import "OCItemPolicyProcessorAvailableOffline.h"
#import "OCItemPolicyProcessorDownloadExpiration.h"
#import "OCItemPolicyProcessorVacuum.h"
#import "OCItemPolicyProcessorVersionUpdates.h"
#import "OCCore+SyncEngine.h"
#import "OCItemPolicy.h"

@implementation OCCore (ItemPolicies)

- (void)addItemPolicy:(OCItemPolicy *)policy options:(OCCoreItemPolicyOption)options completionHandler:(OCCoreCompletionHandler)completionHandler
{
	[self beginActivity:@"Adding item policy"];

	[self.database addItemPolicy:policy completionHandler:^(OCDatabase *db, NSError *error) {
		@synchronized (self->_itemPolicies)
		{
			if (self->_itemPoliciesValid)
			{
				[self->_itemPolicies addObject:policy];
				[self _updatePolicyProcessors];
			}
		}

		[self postItemPoliciesChangedNotification];
		[self postInternalItemPoliciesChangedNotificationForPolicy:policy];

		if (completionHandler != nil)
		{
			completionHandler(error);
		}

		if ((options & OCCoreItemPolicyOptionSkipTrigger) == 0)
		{
			[self runPolicyProcessorsForTrigger:OCItemPolicyProcessorTriggerPoliciesChanged];
		}

		[self endActivity:@"Adding item policy"];
	}];
}

- (void)updateItemPolicy:(OCItemPolicy *)policy options:(OCCoreItemPolicyOption)options completionHandler:(OCCoreCompletionHandler)completionHandler
{
	[self beginActivity:@"Updating item policy"];

	[self.database updateItemPolicy:policy completionHandler:^(OCDatabase *db, NSError *error) {
		@synchronized (self->_itemPolicies)
		{
			if (self->_itemPoliciesValid)
			{
				NSUInteger index;

				if ((index = [self->_itemPolicies indexOfObjectPassingTest:^BOOL(OCItemPolicy * _Nonnull otherPolicy, NSUInteger idx, BOOL * _Nonnull stop) { return ([otherPolicy.databaseID isEqual:policy.databaseID]); }]) != NSNotFound)
				{
					[self->_itemPolicies removeObjectAtIndex:index];
				}
				[self->_itemPolicies addObject:policy];

				[self _updatePolicyProcessors];
			}
		}

		[self postItemPoliciesChangedNotification];
		[self postInternalItemPoliciesChangedNotificationForPolicy:policy];

		if (completionHandler != nil)
		{
			completionHandler(error);
		}

		if ((options & OCCoreItemPolicyOptionSkipTrigger) == 0)
		{
			[self runPolicyProcessorsForTrigger:OCItemPolicyProcessorTriggerPoliciesChanged];
		}

		[self endActivity:@"Updating item policy"];
	}];
}

- (void)removeItemPolicy:(OCItemPolicy *)policy options:(OCCoreItemPolicyOption)options completionHandler:(OCCoreCompletionHandler)completionHandler
{
	[self beginActivity:@"Removing item policy"];

	[self.database removeItemPolicy:policy completionHandler:^(OCDatabase *db, NSError *error) {
		@synchronized (self->_itemPolicies)
		{
			if (self->_itemPoliciesValid)
			{
				NSUInteger index;

				if ((index = [self->_itemPolicies indexOfObjectPassingTest:^BOOL(OCItemPolicy * _Nonnull otherPolicy, NSUInteger idx, BOOL * _Nonnull stop) { return ([otherPolicy.databaseID isEqual:policy.databaseID]); }]) != NSNotFound)
				{
					[self->_itemPolicies removeObjectAtIndex:index];
				}

				[self _updatePolicyProcessors];
			}
		}

		[self postItemPoliciesChangedNotification];
		[self postInternalItemPoliciesChangedNotificationForPolicy:policy];

		if (completionHandler != nil)
		{
			completionHandler(error);
		}

		if ((options & OCCoreItemPolicyOptionSkipTrigger) == 0)
		{
			[self runPolicyProcessorsForTrigger:OCItemPolicyProcessorTriggerPoliciesChanged];
		}

		[self endActivity:@"Removing item policy"];
	}];
}

- (void)retrievePoliciesOfKind:(nullable OCItemPolicyKind)kind affectingItem:(nullable OCItem *)item includeInternal:(BOOL)includeInternal completionHandler:(nonnull void (^)(NSError * _Nullable, NSArray<OCItemPolicy *> * _Nullable))completionHandler
{
	[self loadItemPoliciesWithCompletionHandler:^{
		NSMutableArray<OCItemPolicy *> *affectedByPolicies = nil;

		@synchronized (self->_itemPolicies)
		{
			for (OCItemPolicy *policy in self->_itemPolicies)
			{
				if ( ((kind==nil) || ((kind != nil) && [kind isEqualToString:policy.kind])) &&
				     (includeInternal || (!includeInternal && ![policy.identifier hasPrefix:OCItemPolicyIdentifierInternalPrefix]))
				   )
				{
					if ((item == nil) || ((item != nil) && [policy.condition fulfilledByItem:item]))
					{
						if (affectedByPolicies == nil) { affectedByPolicies = [NSMutableArray new]; }

						[affectedByPolicies addObject:policy];
					}
				}
			}
		}

		completionHandler(nil, affectedByPolicies);
	}];
}

- (void)addItemPolicyProcessor:(OCItemPolicyProcessor *)processor
{
	@synchronized(_itemPolicies)
	{
		processor.core = self;
		[_itemPolicyProcessors addObject:processor];

		[processor updateWithPolicies:_itemPolicies];

		OCSyncReason syncReason;

		if ((syncReason = processor.syncReason) != nil)
		{
			__weak OCItemPolicyProcessor *weakProcessor = processor;

			if (processor.maximumActiveSyncActions != nil)
			{
				// Start a Policy Processor run on initial sync reason count change observer invocation
				processor.hasPendingActionItems = YES;
			}

			[self addSyncReasonCountChangeObserver:^(OCCore * _Nonnull core, BOOL initial, NSDictionary<OCSyncReason,NSNumber *> * _Nullable countBySyncReason) {
				OCItemPolicyProcessor *processor;

				if ((processor = weakProcessor) != nil)
				{
					NSNumber *maximumActiveSyncActions = processor.maximumActiveSyncActions;
					NSNumber *activeSyncActionCount = countBySyncReason[syncReason];

					processor.activeSyncActionCount = activeSyncActionCount;

					if ((maximumActiveSyncActions != nil) && (activeSyncActionCount != nil) &&
					    (activeSyncActionCount.integerValue < maximumActiveSyncActions.integerValue) &&
					    processor.hasPendingActionItems)
					{
						[core runPolicyProcessor:processor forTrigger:OCItemPolicyProcessorTriggerSyncReason];
					}
				}
			} forSyncReason:syncReason withInitial:YES];
		}
	}
}

- (void)removeItemPolicyProcessor:(OCItemPolicyProcessor *)processor
{
	@synchronized(_itemPolicies)
	{
		processor.core = nil;
		[_itemPolicyProcessors removeObject:processor];
	}
}

- (nullable OCItemPolicyProcessor *)itemPolicyProcessorForKind:(OCItemPolicyKind)kind
{
	@synchronized(_itemPolicies)
	{
		for (OCItemPolicyProcessor *processor in _itemPolicyProcessors)
		{
			if ([processor.kind isEqual:kind])
			{
				return (processor);
			}
		}
	}

	return (nil);
}

#pragma mark - Policy processors
- (void)runProtectedPolicyProcessorsForTrigger:(OCItemPolicyProcessorTrigger)triggerMask
{
	[self beginActivity:@"Run policy processors"];

	[self performProtectedSyncBlock:^NSError *{
		[self runPolicyProcessorsForTrigger:triggerMask];
		return (nil);
	} completionHandler:^(NSError *error) {
		[self endActivity:@"Run policy processors"];
	}];
}

- (void)runPolicyProcessorsForTrigger:(OCItemPolicyProcessorTrigger)triggerMask
{
	@synchronized(_itemPolicies)
	{
		for (OCItemPolicyProcessor *policyProcessor in _itemPolicyProcessors)
		{
			[self runPolicyProcessor:policyProcessor forTrigger:triggerMask];
		}
	}
}

- (void)_performActionOfPolicyProcessor:(OCItemPolicyProcessor *)policyProcessor onItem:(OCItem *)item forTrigger:(OCItemPolicyProcessorTrigger)triggerMask foundMatch:(BOOL *)inOutFoundMatch stop:(BOOL *)inOutStop
{
	// Enforce Sync Reason / maximumActiveSyncActions
	if ((policyProcessor.syncReason != nil) && (policyProcessor.maximumActiveSyncActions != nil))
	{
		if ((policyProcessor.activeSyncActionCount != nil) &&
		    (policyProcessor.activeSyncActionCount.integerValue >= policyProcessor.maximumActiveSyncActions.integerValue))
		{
			policyProcessor.hasPendingActionItems = YES;

			if (inOutStop != NULL)
			{
				*inOutStop = YES;
			}
			return;
		}
	}

	// Run Policy Processor
	if (!*inOutFoundMatch)
	{
		*inOutFoundMatch = YES;
		[policyProcessor beginMatchingWithTrigger:triggerMask];
	}

	[policyProcessor performActionOn:item withTrigger:triggerMask];
}

- (void)runPolicyProcessor:(OCItemPolicyProcessor *)policyProcessor forTrigger:(OCItemPolicyProcessorTrigger)triggerMask
{
	OCItemPolicyProcessorTrigger policyProcessorTriggerMask = policyProcessor.triggerMask;

	if ((policyProcessorTriggerMask & triggerMask) != 0)
	{
		OCQueryCondition *matchCondition;
		OCQueryCondition *cleanupCondition;

		[policyProcessor performPreflightOnPoliciesWithTrigger:triggerMask withItems:nil];

		[policyProcessor willEnterTrigger:triggerMask];

		if ((matchCondition = policyProcessor.matchCondition) != nil)
		{
			__block BOOL foundMatch = NO;
			__block BOOL foundItems = NO;
			NSNumber *storedMaxResultCount = matchCondition.maxResultCount;
			BOOL limitQueriedItemResultCount = (
				(policyProcessor.maximumQueriedItems.integerValue > 0) &&
			    	(policyProcessor.syncReason != nil) && (policyProcessor.maximumActiveSyncActions != nil)
			);

			if (limitQueriedItemResultCount)
			{
				// Limiting the result count only works
				matchCondition.maxResultCount = policyProcessor.maximumQueriedItems;
			}

			[self.database iterateCacheItemsForQueryCondition:matchCondition excludeRemoved:NO withIterator:^(NSError *error, OCSyncAnchor syncAnchor, OCItem *item, BOOL *stop) {
				if (item != nil)
				{
					foundItems = YES;
					[self _performActionOfPolicyProcessor:policyProcessor onItem:item forTrigger:triggerMask foundMatch:&foundMatch stop:stop];
				}
			}];

			if (foundMatch)
			{
				[policyProcessor endMatchingWithTrigger:triggerMask];
			}

			policyProcessor.hasPendingActionItems = foundItems;

			if (limitQueriedItemResultCount)
			{
				matchCondition.maxResultCount = storedMaxResultCount;
			}
		}

		if ((cleanupCondition = policyProcessor.cleanupCondition) != nil)
		{
			__block BOOL foundMatch = NO;

			[self.database iterateCacheItemsForQueryCondition:cleanupCondition excludeRemoved:NO withIterator:^(NSError *error, OCSyncAnchor syncAnchor, OCItem *item, BOOL *stop) {
				if (item != nil)
				{
					if (!foundMatch)
					{
						foundMatch = YES;
						[policyProcessor beginCleanupWithTrigger:triggerMask];
					}

					[policyProcessor performCleanupOn:item withTrigger:triggerMask];
				}
			}];

			if (foundMatch)
			{
				[policyProcessor endCleanupWithTrigger:triggerMask];
			}
		}

		[policyProcessor didPassTrigger:triggerMask];
	}
}

- (void)runPolicyProcessorsOnNewUpdatedAndDeletedItems:(NSArray <OCItem *> *)items forTrigger:(OCItemPolicyProcessorTrigger)triggerMask
{
	@synchronized(_itemPolicies)
	{
		for (OCItemPolicyProcessor *policyProcessor in _itemPolicyProcessors)
		{
			if ((policyProcessor.triggerMask & triggerMask) != 0)
			{
				OCQueryCondition *matchCondition;
				OCQueryCondition *cleanupCondition;

				[policyProcessor performPreflightOnPoliciesWithTrigger:triggerMask withItems:items];

				[policyProcessor willEnterTrigger:triggerMask];

				if ((matchCondition = policyProcessor.matchCondition) != nil)
				{
					__block BOOL foundMatch = NO;

					for (OCItem *item in items)
					{
						if ([matchCondition fulfilledByItem:item])
						{
							BOOL stop = NO;

							[self _performActionOfPolicyProcessor:policyProcessor onItem:item forTrigger:triggerMask foundMatch:&foundMatch stop:&stop];

							if (stop) { break; }
						}
					}

					if (foundMatch)
					{
						[policyProcessor endMatchingWithTrigger:triggerMask];
					}
				}

				if ((cleanupCondition = policyProcessor.cleanupCondition) != nil)
				{
					__block BOOL foundMatch = NO;

					for (OCItem *item in items)
					{
						if ([cleanupCondition fulfilledByItem:item])
						{
							if (!foundMatch)
							{
								foundMatch = YES;
								[policyProcessor beginCleanupWithTrigger:triggerMask];
							}

							[policyProcessor performCleanupOn:item withTrigger:triggerMask];
						}
					}

					if (foundMatch)
					{
						[policyProcessor endCleanupWithTrigger:triggerMask];
					}
				}

				[policyProcessor didPassTrigger:triggerMask];
			}
		}
	}
}

- (void)_updatePolicyProcessors
{
	@synchronized(_itemPolicies)
	{
		for (OCItemPolicyProcessor *policyProcessor in _itemPolicyProcessors)
		{
			[policyProcessor updateWithPolicies:_itemPolicies];
		}
	}
}

#pragma mark - IPC
- (OCIPCNotificationName)itemPoliciesChangedNotificationName
{
	return ([OCIPCNotificationNameItemPoliciesChangedPrefix stringByAppendingFormat:@".%@", self.bookmark.uuidString]);
}

- (void)setupItemPolicies
{
	// Add item policy processors
	[self addItemPolicyProcessor:[[OCItemPolicyProcessorAvailableOffline alloc] initWithCore:self]];
	[self addItemPolicyProcessor:[[OCItemPolicyProcessorDownloadExpiration alloc] initWithCore:self]];
	[self addItemPolicyProcessor:[[OCItemPolicyProcessorVacuum alloc] initWithCore:self]];
	[self addItemPolicyProcessor:[[OCItemPolicyProcessorVersionUpdates alloc] initWithCore:self]];

	// Load item policies to update processors
	[self loadItemPoliciesWithCompletionHandler:nil];

	// Listen to change notifications
	[[OCIPNotificationCenter sharedNotificationCenter] addObserver:self forName:self.itemPoliciesChangedNotificationName withHandler:^(OCIPNotificationCenter * _Nonnull notificationCenter, OCCore * _Nonnull core, OCIPCNotificationName  _Nonnull notificationName) {
		[core invalidateItemPolicies];
	}];
}

- (void)postItemPoliciesChangedNotification
{
	[[OCIPNotificationCenter sharedNotificationCenter] postNotificationForName:self.itemPoliciesChangedNotificationName ignoreSelf:YES];
}

- (void)teardownItemPolicies
{
	[[OCIPNotificationCenter sharedNotificationCenter] removeObserver:self forName:self.itemPoliciesChangedNotificationName];
}

#pragma mark - Change notification
- (void)postInternalItemPoliciesChangedNotificationForPolicy:(OCItemPolicy *)policy
{
	if ([policy.kind isEqual:OCItemPolicyKindAvailableOffline])
	{
		@synchronized(_availableOfflineFolderLocations)
		{
			_availableOfflineCacheValid = NO;
		}
	}

	[NSNotificationCenter.defaultCenter postNotificationName:OCCoreItemPoliciesChangedNotification object:policy.kind];
}

#pragma mark - Invalidation and lazy loading
- (void)invalidateItemPolicies
{
	@synchronized(self->_itemPolicies)
	{
		_itemPoliciesValid = NO;
		[_itemPolicies removeAllObjects];

		[self loadItemPoliciesWithCompletionHandler:nil];
	}
}

- (void)loadItemPoliciesWithCompletionHandler:(nullable dispatch_block_t)completionHandler
{
	BOOL isValid;

	@synchronized(self->_itemPolicies)
	{
		isValid = _itemPoliciesValid;
	}

	if (isValid)
	{
		if (completionHandler != nil)
		{
			completionHandler();
		}
	}
	else
	{
		[self.database retrieveItemPoliciesForKind:nil path:nil localID:nil identifier:nil completionHandler:^(OCDatabase *db, NSError *error, NSArray<OCItemPolicy *> *itemPolicies) {
			@synchronized(self->_itemPolicies)
			{
				self->_itemPoliciesValid = YES;
				[self->_itemPolicies setArray:itemPolicies];

				[self _updatePolicyProcessors];
			}

			if (completionHandler != nil)
			{
				completionHandler();
			}
		}];
	}
}

@end

OCIPCNotificationName OCIPCNotificationNameItemPoliciesChangedPrefix = @"org.owncloud.itempolicies.changed";

NSNotificationName OCCoreItemPoliciesChangedNotification = @"OCCoreItemPoliciesChangedNotification";

NSErrorUserInfoKey OCErrorItemPoliciesKey = @"item-policies";
