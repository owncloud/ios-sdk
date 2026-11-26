//
//  OCQuery+Internal.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 02.04.18.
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

#import "OCQuery.h"
#import "OCDataTypes.h"

@interface OCQuery (Internal)

#pragma mark - Update full results
- (void)setFullQueryResults:(NSMutableArray <OCItem *> *)fullQueryResults;
- (NSMutableArray <OCItem *> *)fullQueryResults;

- (void)mergeItemsToFullQueryResults:(NSArray <OCItem *> *)mergeItems syncAnchor:(OCSyncAnchor)syncAnchor;

- (OCCoreItemList *)fullQueryResultsItemList;

#pragma mark - Data source
- (void)updateDataSourceSpecialItemsForItems:(NSArray<OCItem *> *)items;

#pragma mark - Update processed results
- (void)updateProcessedResultsIfNeeded:(BOOL)ifNeeded;
- (OCDataSourceState)_dataSourceState;

#pragma mark - Needs recomputation
- (void)performUpdates:(dispatch_block_t)updates;
- (void)beginUpdates;
- (void)endUpdates;

- (void)setNeedsRecomputation;

#pragma mark - Queue
- (void)queueBlock:(dispatch_block_t)block;

@end
