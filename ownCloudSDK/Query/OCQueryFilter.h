//
//  OCQueryFilter.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 06.02.18.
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

#import <Foundation/Foundation.h>

@class OCQuery;
@class OCItem;
@class OCQueryFilter;

#pragma mark - Protocol
@protocol OCQueryFilter <NSObject>

- (BOOL)query:(OCQuery *)query shouldIncludeItem:(OCItem *)item; //!< Returns YES if the item should be part of the query result, NO if it should not be.

@optional
- (NSArray <OCItem *> *)query:(OCQuery *)query filterItems:(NSArray <OCItem *> *)items; //!< Returns only those items that should be included in the query result.

@end

#pragma mark - Types
typedef NSString* OCQueryFilterIdentifier; //!< NSString representing a query filter's identifier.
typedef BOOL(^OCQueryFilterHandler)(OCQuery *query, OCQueryFilter *filter, OCItem *item);  //!< Block used to filter query results. Returns YES if an item should be included in the results, NO otherwise.

#pragma mark - Convenience class
@interface OCQueryFilter : NSObject <OCQueryFilter>
{
	OCQueryFilterHandler _filterHandler;
}

@property(copy) OCQueryFilterHandler filterHandler;

+ (instancetype)filterWithHandler:(OCQueryFilterHandler)filterHandler; //!< Returns an auto-released, block-based query filter.

@end
