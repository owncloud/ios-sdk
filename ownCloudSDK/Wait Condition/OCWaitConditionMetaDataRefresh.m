//
//  OCWaitConditionMetaDataRefresh.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.02.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

#import "OCWaitConditionMetaDataRefresh.h"
#import "OCCore.h"
#import "OCCore+SyncEngine.h"

@interface OCWaitConditionMetaDataRefresh ()
{
	OCCoreItemTracking _itemTracker;
}

@end

@implementation OCWaitConditionMetaDataRefresh

+ (instancetype)waitForLocation:(OCLocation *)location versionOtherThan:(OCItemVersionIdentifier *)itemVersionIdentifier until:(NSDate * _Nullable)expirationDate
{
	OCWaitConditionMetaDataRefresh *waitCondition = [OCWaitConditionMetaDataRefresh new];

	waitCondition.itemLocation = location;
	waitCondition.itemVersionIdentifier = itemVersionIdentifier;
	waitCondition.expirationDate = expirationDate;

	return (waitCondition);
}

- (void)evaluateWithOptions:(OCWaitConditionOptions)options completionHandler:(OCWaitConditionEvaluationResultHandler)completionHandler
{
	OCWaitConditionState state = OCWaitConditionStateWait;

	if (completionHandler == nil) { return; }

	// Check if the meta data has changed
	OCCore *core = nil;
	OCSyncRecord *syncRecord = options[OCWaitConditionOptionSyncRecord];
	OCSyncRecordID syncRecordID = syncRecord.recordID;

	// NSLog(@"Retry:Evaluating %@ with %@", self, options);

	if ((core = options[OCWaitConditionOptionCore]) != nil)
	{
		NSError *error = nil;
		OCItem *cachedItem = nil;

		if ((cachedItem = [core cachedItemAtLocation:self.itemLocation error:&error]) != nil)
		{
			// Get latest remote version
			cachedItem = (cachedItem.remoteItem != nil) ? cachedItem.remoteItem : cachedItem;

			// Check path
			if ((cachedItem.path != nil) && ![self.itemLocation.path isEqual:cachedItem.path])
			{
				OCLogDebug(@"Metadata refresh wait condition found change of %@, now %@ - proceeding with sync record %@", self.itemLocation.path, cachedItem.path, syncRecordID);

				state = OCWaitConditionStateProceed;
			}

			// Check itemVersionIdentifier
			if (self.itemVersionIdentifier != nil)
			{
				if (![cachedItem.itemVersionIdentifier isEqual:self.itemVersionIdentifier])
				{
					// Item version identifier has changed
					OCLogDebug(@"Metadata refresh wait condition found change of %@: %@ vs %@ - proceeding with sync record %@", self.itemLocation.path, self.itemVersionIdentifier, cachedItem.itemVersionIdentifier, syncRecordID);

					state = OCWaitConditionStateProceed;
				}
			}
		}
		else
		{
			// Item is gone
			OCLogDebug(@"Metadata refresh wait condition found %@ missing - proceeding with sync record %@", self.itemLocation.path, syncRecordID);

			state = OCWaitConditionStateProceed;
		}
	}

	// Check if the condition has expired
	if ((_expirationDate != nil) && ([_expirationDate timeIntervalSinceNow] < 0) && (state == OCWaitConditionStateWait))
	{
		OCLogDebug(@"Metadata refresh wait condition timed out for %@, sync record %@", self.itemLocation.path, syncRecordID);
		state = OCWaitConditionStateProceed;
	}

	// Watch path
	if (state == OCWaitConditionStateWait)
	{
		if (_itemTracker == nil)
		{
			__weak OCWaitConditionMetaDataRefresh *weakSelf = self;
			__weak OCCore *weakCore = core;
			__block BOOL didNotify = NO;
			OCLocation *itemLocation = self.itemLocation;

			_itemTracker = [core trackItemAtLocation:itemLocation trackingHandler:^(NSError * _Nullable error, OCItem * _Nullable item, BOOL isInitial) {
				OCWaitConditionMetaDataRefresh *strongSelf = weakSelf;
				BOOL doNotify = NO;

				item = (item.remoteItem != nil) ? item.remoteItem : item;

				if ((item == nil) && (error == nil))
				{
					if (!didNotify)
					{
						didNotify = YES;

						OCWTLogDebug(nil, @"Metadata refresh wait condition notified of removal of %@ - waking up sync record %@", weakSelf.itemLocation, syncRecordID);

						doNotify = YES;
					}
				}

				if ((item.path != nil) && ![itemLocation.path isEqual:item.path])
				{
					if (!didNotify)
					{
						didNotify = YES;

						OCWTLogDebug(nil, @"Metadata refresh wait condition notified of move of %@ to %@ - waking up sync record %@", weakSelf.itemLocation, item.path, syncRecordID);

						doNotify = YES;
					}
				}

				if (![item.itemVersionIdentifier isEqual:self.itemVersionIdentifier])
				{
					if (!didNotify)
					{
						didNotify = YES;

						OCWTLogDebug(nil, @"Metadata refresh wait condition notified of change of %@: %@ vs %@ - waking up sync record %@", weakSelf.itemLocation, weakSelf.itemVersionIdentifier, item.itemVersionIdentifier, syncRecordID);

						doNotify = YES;
					}
				}

				if (doNotify)
				{
					[weakCore wakeupSyncRecord:syncRecordID waitCondition:self userInfo:nil result:nil];
					strongSelf->_itemTracker = nil;
				}
			}];
		}
	}

	completionHandler(state, NO, nil);
}

#pragma mark - Event handling
- (BOOL)handleEvent:(OCEvent *)event withOptions:(OCWaitConditionOptions)options sender:(id)sender
{
	if (event.eventType == OCEventTypeWakeupSyncRecord)
	{
		return (YES);
	}

	return ([super handleEvent:event withOptions:options sender:sender]);
}

- (NSDate *)nextRetryDate
{
	return (_expirationDate);
}

#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (void)encodeWithCoder:(nonnull NSCoder *)coder
{
	[super encodeWithCoder:coder];

	[coder encodeObject:_itemLocation forKey:@"itemLocation"];
	[coder encodeObject:_expirationDate forKey:@"expirationDate"];
	[coder encodeObject:_itemVersionIdentifier forKey:@"itemVersionIdentifier"];
}

- (nullable instancetype)initWithCoder:(nonnull NSCoder *)decoder
{
	if ((self = [super initWithCoder:decoder]) != nil)
	{
		_itemLocation = [decoder decodeObjectOfClass:OCLocation.class forKey:@"itemLocation"];
		_expirationDate = [decoder decodeObjectOfClass:[NSDate class] forKey:@"expirationDate"];
		_itemVersionIdentifier = [decoder decodeObjectOfClass:[OCItemVersionIdentifier class] forKey:@"itemVersionIdentifier"];

		if (_itemLocation == nil)
		{
			NSString *itemPath;

			if ((itemPath = [decoder decodeObjectOfClass:NSString.class forKey:@"itemPath"]) != nil)
			{
				_itemLocation = [OCLocation legacyRootPath:itemPath];
			}
		}
	}

	return (self);
}

@end
