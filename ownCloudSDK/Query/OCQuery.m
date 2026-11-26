//
//  OCQuery.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 05.02.18.
//  Copyright © 2018 ownCloud GmbH. All rights reserved.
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

#import "OCCore.h"
#import "OCQuery.h"
#import "OCQuery+Internal.h"
#import "OCLogger.h"
#import "OCQueryCondition+Item.h"
#import "OCItem+OCDataItem.h"
#import "NSError+OCError.h"

#import <objc/runtime.h>

#define OCQueryMeasurementLogLevel	OCLogLevelVerbose
#define OCQueryPerformMeasurement	([OCLogger logsForLevel:OCQueryMeasurementLogLevel])

@implementation OCQuery

#pragma mark - Location
@synthesize queryLocation = _queryLocation;
@synthesize queryItem = _queryItem;

#pragma mark - State
@synthesize state = _state;

#pragma mark - Sorting
@synthesize sortComparator = _sortComparator;

#pragma mark - Filtering
@synthesize filters = _filters;

#pragma mark - Query results
@synthesize queryResults = _queryResults;
@synthesize rootItem = _rootItem;
@synthesize includeRootItem = _includeRootItem;

#pragma mark - Change Sets
@synthesize hasChangesAvailable = _hasChangesAvailable;
@synthesize delegate = _delegate;
@synthesize changesAvailableNotificationHandler = _changesAvailableNotificationHandler;

#pragma mark - Initializers
+ (instancetype)queryForLocation:(OCLocation *)location
{
	OCQuery *query = [self new];

	query.queryLocation = location;
	query.includeRootItem = NO;

	if (OCQueryPerformMeasurement)
	{
		OCMeasurement *measurement = [OCMeasurement measurementWithTitle:[NSString stringWithFormat:@"Query for path %@ on drive %@", location.path, location.driveID]];
		[query attachMeasurement:measurement];
	}

	return (query);
}

+ (instancetype)queryWithItem:(OCItem *)rootItem
{
	OCQuery *query = [self new];
	
	query.queryItem = rootItem;
	query.includeRootItem = YES;

	if (OCQueryPerformMeasurement)
	{
		OCMeasurement *measurement = [OCMeasurement measurementWithTitle:[NSString stringWithFormat:@"Query with item %@", rootItem.path]];
		[query attachMeasurement:measurement];
	}

	return (query);
}

+ (instancetype)queryForChangesSinceSyncAnchor:(OCSyncAnchor)syncAnchor
{
	OCQuery *query = [self new];

	query.querySinceSyncAnchor = syncAnchor;

	if (OCQueryPerformMeasurement)
	{
		OCMeasurement *measurement = [OCMeasurement measurementWithTitle:[NSString stringWithFormat:@"Query since sync anchor %@", syncAnchor]];
		[query attachMeasurement:measurement];
	}

	return (query);
}

+ (instancetype)queryWithCustomSource:(OCQueryCustomSource)customSource inputFilter:(id<OCQueryFilter>)inputFilter
{
	OCQuery *query = [self new];

	query.isCustom = YES;

	query.customSource = customSource;
	query.inputFilter = inputFilter;

	if (OCQueryPerformMeasurement)
	{
		OCMeasurement *measurement = [OCMeasurement measurementWithTitle:[NSString stringWithFormat:@"Query with custom source %@", customSource]];
		[query attachMeasurement:measurement];
	}

	return (query);
}

+ (instancetype)queryWithCondition:(OCQueryCondition *)condition inputFilter:(nullable id<OCQueryFilter>)inputFilter
{
	OCCancelAction *cancelAction = [OCCancelAction new];
	OCQueryCustomSource customSource = ^(OCCore *core, OCQuery *query, OCQueryCustomResultHandler resultHandler) {
		[core.vault.database retrieveCacheItemsForQueryCondition:condition cancelAction:cancelAction completionHandler:^(OCDatabase *db, NSError *error, OCSyncAnchor syncAnchor, NSArray<OCItem *> *items) {
			resultHandler(error, items);
		}];
	};
	OCQuery *query;

	if (inputFilter == nil)
	{
		inputFilter = [OCQueryFilter filterWithHandler:^BOOL(OCQuery *query, OCQueryFilter *filter, OCItem *item) {
			return ([condition fulfilledByItem:item]);
		}];
	}

	if ((query = [self queryWithCustomSource:customSource inputFilter:inputFilter]) != nil)
	{
		query.stopAction = cancelAction;
		query.sortComparator = condition.itemComparator;
	}

	if (OCQueryPerformMeasurement)
	{
		OCMeasurement *measurement = [OCMeasurement measurementWithTitle:[NSString stringWithFormat:@"Query with query condition %@", condition]];
		[query attachMeasurement:measurement];
	}

	return (query);
}

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_queue = dispatch_queue_create(NULL, DISPATCH_QUEUE_SERIAL_WITH_AUTORELEASE_POOL);
	}

	return (self);
}

#pragma mark - Custom queries
- (void)provideFullQueryResultsForCore:(OCCore *)core resultHandler:(OCQueryCustomResultHandler)resultHandler
{
	if (_customSource != nil)
	{
		_customSource(core, self, resultHandler);
	}
	else
	{
		OCLogWarning(@"full query results requested for %@, but .customSource==nil - returning insufficient parameters error", self);
		resultHandler(OCError(OCErrorInsufficientParameters), nil);
	}
}

- (void)modifyFullQueryResults:(BOOL(^)(NSMutableArray <OCItem *> *fullQueryResults, OCCoreItemList *(^CoreItemListProvider)(void)))modificator
{
	if (modificator != nil)
	{
		@synchronized(self)
		{
			if (modificator(_fullQueryResults, ^{ return ([self fullQueryResultsItemList]); }))
			{
				// Release cached item list
				_fullQueryResultsItemList = nil;

				// Signal recomputation is needed
				[self setNeedsRecomputation];
			}
		}
	}
}

- (void)updateWithAddedItems:(nullable OCCoreItemList *)addedItems updatedItems:(nullable OCCoreItemList *)updatedItems removedItems:(nullable OCCoreItemList *)removedItems
{
	if (self.inputFilter != nil)
	{
		[self modifyFullQueryResults:^BOOL(NSMutableArray<OCItem *> * _Nonnull fullQueryResults, OCCoreItemList * _Nonnull (^ _Nonnull coreItemListProvider)(void)) {
			BOOL madeChanges = NO;

			if (addedItems != nil)
			{
				for (OCItem *addedItem in addedItems.items)
				{
					if ([self.inputFilter query:self shouldIncludeItem:addedItem])
					{
						// Add new items that match the filter
						[fullQueryResults addObject:addedItem];
						madeChanges = YES;
					}
				}
			}

			if (updatedItems != nil)
			{
				OCCoreItemList *fullQueryResultsItemList = coreItemListProvider();

				for (OCItem *updatedItem in updatedItems.items)
				{
					OCLocalID updatedItemLocalID = updatedItem.localID;
					OCItem *existingItem = (updatedItemLocalID != nil) ? fullQueryResultsItemList.itemsByLocalID[updatedItemLocalID] : nil;

					if ([self.inputFilter query:self shouldIncludeItem:updatedItem])
					{
						if (existingItem != nil)
						{
							// Update existing items that match the filter
							NSUInteger indexOfExistingItem;

							if ((indexOfExistingItem = [fullQueryResults indexOfObjectIdenticalTo:existingItem]) != NSNotFound)
							{
								[fullQueryResults replaceObjectAtIndex:indexOfExistingItem withObject:updatedItem];
							}
						}
						else
						{
							// Add items that match the filter after having been updated
							[fullQueryResults addObject:updatedItem];
						}

						madeChanges = YES;
					}
					else
					{
						if (existingItem != nil)
						{
							// Remove items that no longer match the filter after having been updated
							[fullQueryResults removeObject:existingItem];
							madeChanges = YES;
						}
					}
				}
			}

			if (removedItems != nil)
			{
				OCCoreItemList *fullQueryResultsItemList = coreItemListProvider();

				// Remove removed items in the query result set
				for (OCItem *removedItem in removedItems.items)
				{
					OCItem *removeItem;

					// Remove removed item itself
					if ((removeItem = fullQueryResultsItemList.itemsByLocalID[removedItem.localID]) != nil)
					{
						[fullQueryResults removeObject:removeItem];
						madeChanges = YES;
					}

					// In case of a removed folder, remove all items in the folder and its subfolders, too
					if (removedItem.type == OCItemTypeCollection)
					{
						NSMutableArray<OCItem *> *containedItems = nil;

						// Find all contained items
						for (OCItem *item in fullQueryResults)
						{
							if (OCNAIsEqual(item.driveID, removeItem.driveID) && 	// item in same drive
							    [item.path hasPrefix:removedItem.path])		// item below removed folder
							{
								if (containedItems == nil) {
									containedItems = [NSMutableArray new];
								}

								[containedItems addObject:item];
							}
						}

						// Remove contained items
						if (containedItems != nil)
						{
							[fullQueryResults removeObjectsInArray:containedItems];
							madeChanges = YES;

							// OCLogDebug(@"Recursive removal of %@ removed: %@", removedItem.location, containedItems);
						}
					}
				}
			}

			return (madeChanges);
		}];
	}
	else
	{
		OCLogWarning(@"-[OCQuery updateWithAddedItems:updatedItems:removedItems:] not performing any action on custom query %@ because no inputFilter is set", self);
	}
}

#pragma mark - Sorting
- (void)setSortComparator:(NSComparator)sortComparator
{
	@synchronized(self)
	{
		_sortComparator = [sortComparator copy];
	}

	[self setNeedsRecomputation];
}

#pragma mark - Filtering
- (void)addFilter:(id<OCQueryFilter>)filter withIdentifier:(OCQueryFilterIdentifier)identifier
{
	if (filter == nil) { return; }

	@synchronized(self)
	{
		if (_filters == nil) { _filters = [NSMutableArray new]; }
		if (_filtersByIdentifier == nil) { _filtersByIdentifier = [NSMutableDictionary new]; }

		[_filters addObject:filter];

		if (identifier != nil)
		{
			[_filtersByIdentifier setObject:filter forKey:identifier];
			objc_setAssociatedObject(filter, (__bridge void *)[OCQuery class], identifier, OBJC_ASSOCIATION_RETAIN);
		}
	}

	[self setNeedsRecomputation];
}

- (id<OCQueryFilter>)filterWithIdentifier:(OCQueryFilterIdentifier)identifier
{
	if (identifier == nil) { return(nil); }

	@synchronized(self)
	{
		return ([_filtersByIdentifier objectForKey:identifier]);
	}
}

- (void)updateFilter:(id<OCQueryFilter>)filter applyChanges:(void(^)(id<OCQueryFilter> filter))applyChangesBlock
{
	if (filter == nil) { return; }
	if (applyChangesBlock == nil) { return; }

	@synchronized(self)
	{
		applyChangesBlock(filter);
	}

	[self setNeedsRecomputation];
}

- (void)removeFilter:(id<OCQueryFilter>)filter
{
	if (filter == nil) { return; }

	@synchronized(self)
	{
		NSString *identifier;

		if ((identifier = objc_getAssociatedObject(filter, (__bridge void *)[OCQuery class])) != nil)
		{
			[_filtersByIdentifier removeObjectForKey:identifier];
		}

		[_filters removeObject:filter];
	}

	[self setNeedsRecomputation];
}

#pragma mark - State
- (void)setState:(OCQueryState)state
{
	if (_state != state)
	{
		_state = state;

		if ((_state != OCQueryStateStarted) && (_state != OCQueryStateStopped))
		{
			[self setHasChangesAvailable:YES];
		}

		if ((_delegate != nil) && [_delegate respondsToSelector:@selector(queryHasChangedState:)])
		{
			[_delegate queryHasChangedState:self];
		}
	}
}

#pragma mark - Query results
- (NSArray<OCItem *> *)queryResults
{
	NSArray<OCItem *> *queryResults = nil;

	@synchronized(self)
	{
		[self updateProcessedResultsIfNeeded:YES];

		queryResults = _processedQueryResults;
	}

	return (queryResults);
}

#pragma mark - Data sources
- (OCDataSource *)queryResultsDataSource
{
	@synchronized(self)
	{
		if (_queryResultsDataSource == nil)
		{
			_queryResultsDataSource = [[OCDataSourceArray alloc] init];

			[self updateDataSourceSpecialItemsForItems:_processedQueryResults];
			[_queryResultsDataSource setVersionedItems:_processedQueryResults];
		}
	}

	return (_queryResultsDataSource);
}

#pragma mark - Change Sets
- (void)setHasChangesAvailable:(BOOL)hasChangesAvailable
{
	BOOL sendUpdates = NO;

	@synchronized(self)
	{
		_hasChangesAvailable = YES;

		if (_activeUpdateCounter == 0)
		{
			sendUpdates = YES;
		}
	}

	if (_hasChangesAvailable && (_state != OCQueryStateStopped))
	{
		OCMeasureEvent(self, @"query", ([NSString stringWithFormat:@"Has changes available, state=%lu", (unsigned long)_state]));
		OCMeasureLog(self);

		if ((_delegate != nil) && ([_delegate respondsToSelector:@selector(queryHasChangesAvailable:)]))
		{
			[_delegate queryHasChangesAvailable:self];
		}

		if (_changesAvailableNotificationHandler != nil)
		{
			_changesAvailableNotificationHandler(self);
		}
	}
}

- (void)requestChangeSetWithFlags:(OCQueryChangeSetRequestFlag)flags completionHandler:(OCQueryChangeSetRequestCompletionHandler)completionHandler
{
	NSArray <OCItem *> *processedResults=nil, *lastResults=nil;
	OCSyncAnchor syncAnchor = nil;
	BOOL changesAvailable = NO;

	@synchronized(self)
	{
		[self updateProcessedResultsIfNeeded:YES];

		processedResults = _processedQueryResults;
		lastResults = _lastQueryResults;

		changesAvailable = _hasChangesAvailable;

		_lastQueryResults = _processedQueryResults;

		if (_hasChangesAvailable)
		{
			[self willChangeValueForKey:@"hasChangesAvailable"];
			_hasChangesAvailable = NO;
			[self didChangeValueForKey:@"hasChangesAvailable"];
		}

		// Special handling for queries targeting a sync anchor: drop all entries when a change set is requested
		if (self.querySinceSyncAnchor != nil)
		{
			_fullQueryResults = [NSMutableArray new];
			_processedQueryResults = [NSMutableArray new];
			_lastQueryResults = [NSMutableArray new];

			syncAnchor = _lastMergeSyncAnchor;
		}

		// Process on serial queue in the background to ensure completionHandlers are called/change sets are returned in order of requests and to return from this method immediately
		[self queueBlock:^{
			OCQueryChangeSet *changeSet=nil;

			if (changesAvailable)
			{
				changeSet = [[OCQueryChangeSet alloc] initWithQueryResult:processedResults relativeTo:(((flags & OCQueryChangeSetRequestFlagOnlyResults)!=0)?lastResults:nil)];
			}
			else
			{
				changeSet = [[OCQueryChangeSet alloc] initWithQueryResult:processedResults relativeTo:nil];
				changeSet.containsChanges = NO;
			}

			changeSet.syncAnchor = syncAnchor;

			if (completionHandler != nil)
			{
				completionHandler(self, changeSet);
			}
		}];
	}
}

- (NSString *)_stateAsString
{
	switch (self.state)
	{
		case OCQueryStateStopped:
			return (@"stopped");
		break;

		case OCQueryStateStarted:
			return (@"started");
		break;

		case OCQueryStateContentsFromCache:
			return (@"contents from cache");
		break;

		case OCQueryStateWaitingForServerReply:
			return (@"waiting for server reply");
		break;

		case OCQueryStateTargetRemoved:
			return (@"target removed");
		break;

		case OCQueryStateIdle:
			return (@"idle");
		break;
	}

	return (@"?");
}

- (NSString *)description
{
	return ([NSString stringWithFormat:@"<%@: %p, %@=%@, state=%@>", NSStringFromClass(self.class), self,
			((self.queryLocation != nil) ? @"location" : ((self.queryItem != nil) ? @"item" : @"?")),
			((self.queryLocation != nil) ? self.queryLocation : ((self.queryItem != nil) ? [NSString stringWithFormat:@"%@ (localID: %@)", self.queryItem.location, self.queryItem.localID] : @"?")),
			[self _stateAsString]
		]);
}

@end

NSNotificationName OCQueryDidChangeStateNotification = @"OCQueryDidChangeState";
NSNotificationName OCQueryHasChangesAvailableNotification = @"OCQueryHasChangesAvailable";
