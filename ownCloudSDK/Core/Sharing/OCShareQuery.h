//
//  OCShareQuery.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 13.03.19.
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

#import <Foundation/Foundation.h>
#import "OCCoreQuery.h"
#import "OCItem.h"
#import "OCShare.h"
#import "OCDataSourceArray.h"

NS_ASSUME_NONNULL_BEGIN

@class OCShareQuery;
@class OCShareRole;

typedef void(^OCShareQueryChangesAvailableNotificationHandler)(OCShareQuery *query);

@interface OCShareQuery : OCCoreQuery

@property(assign) OCShareScope scope;	//!< The scope of the query
@property(strong,nullable) OCItem *item; //!< The item for scopes OCShareScopeItem, OCShareScopeItemWithReshares and OCShareScopeSubItems.

@property(assign) NSTimeInterval refreshInterval; //!< Minimum amount of time between polling the server to refresh the query's results. A value of 0 turns off polling (default). The refresh interval needs to be set before starting the query.
@property(strong) NSDate *lastRefreshStarted; //!< The last time a refresh was initiated by the core
@property(strong) NSDate *lastRefreshed; //!< The last time the query was refreshed with results from the server

@property(readonly,strong,nonatomic) NSArray <OCShare *> *queryResults; //!< KVO-observable array of OCShares resulting from the query

@property(nullable,copy) OCShareQueryChangesAvailableNotificationHandler initialPopulationHandler; //!< If set, this block is called when the query results have been initially populated with the first server response triggered by the query. Once the block was called, this property is set to nil.
@property(nullable,copy) OCShareQueryChangesAvailableNotificationHandler changesAvailableNotificationHandler; //!< If set, this block is called whenever the .queryResults have changed.

@property(nullable,strong) NSArray<OCShareRole *> *allowedRoles;
@property(nullable,strong) NSArray<OCShareActionID> *allowedPermissionActions;

@property(readonly,nonatomic) OCDataSourceArray *dataSource; //!< Data source (created on demand) serving query results

+ (nullable instancetype)queryWithScope:(OCShareScope)scope item:(nullable OCItem *)item;

@end

NS_ASSUME_NONNULL_END
