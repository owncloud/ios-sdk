//
//  OCDataSourceComposition.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 08.04.22.
//  Copyright © 2022 ownCloud GmbH. All rights reserved.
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

#import "OCDataSourceArray.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCDataSourceComposition : OCDataSourceArray

@property(strong,nonatomic) NSArray<OCDataSource *> *sources;

#pragma mark - Filter and sorting helpers
+ (OCDataSourceItemFilter)itemFilterWithItemRetrieval:(BOOL)itemRetrieval fromRecordFilter:(OCDataSourceItemRecordFilter)itemRecordFilter; //!< Adds boilerplate code to itemRecordFilter to retrieve the item records for the item references. If itemRetrieval is true, will synchronously retrieve the item before invoking itemRecordFilter.
+ (OCDataSourceItemComparator)itemComparatorWithItemRetrieval:(BOOL)itemRetrieval fromRecordComparator:(OCDataSourceItemRecordComparator)itemRecordComparator; //!< Adds boilerplate code to itemRecordComparator to retrieve the item records for the item references. If itemRetrieval is true, will synchronously retrieve the items before invoking itemRecordComparator.

#pragma mark - Initialization
- (instancetype)initWithSources:(NSArray<OCDataSource *> *)sources applyCustomizations:(nullable void(^)(OCDataSourceComposition *))customizationApplicator; //!< Creates a new data source composed from other data sources. The passed customizationApplicator will be called before the initial composition, allowing to apply customizations like filters and sort comparators.

#pragma mark - Lookup
- (nullable OCDataSource *)dataSourceForItemReference:(OCDataItemReference)itemRef; //!< Returns the data source that stores itemRef - or nil if none of the data sources contained the item

#pragma mark - Add/Remove sources
- (void)addSources:(NSArray<OCDataSource *> *)sources;
- (void)insertSources:(NSArray<OCDataSource *> *)sources after:(OCDataSource *)otherSource;
- (void)removeSources:(NSArray<OCDataSource *> *)source;

#pragma mark - Filtering and sorting (merged item set)
@property(copy,nullable,nonatomic) OCDataSourceItemFilter filter; //!< Filter to apply to the combined item set
@property(copy,nullable,nonatomic) OCDataSourceItemComparator sortComparator; //!< Sort comparator to apply to the combined item set

#pragma mark - Filtering and sorting (individual sources)
- (void)setInclude:(BOOL)include forSource:(OCDataSource *)source; //!< Include or exclude items from an individual source
- (void)setFilter:(nullable OCDataSourceItemFilter)filter forSource:(OCDataSource *)source; //!< Filter to apply to an individual source
- (void)setSortComparator:(nullable OCDataSourceItemComparator)sortComparator forSource:(OCDataSource *)source; //!< Filter to apply to an individual source

@end

NS_ASSUME_NONNULL_END
