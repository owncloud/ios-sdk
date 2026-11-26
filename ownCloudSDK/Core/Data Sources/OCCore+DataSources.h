//
//  OCCore+DataSources.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 28.03.22.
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

#import <ownCloudSDK/ownCloudSDK.h>

NS_ASSUME_NONNULL_BEGIN

@interface OCCore (DataSources)

#pragma mark - Drives data sources (event-driven)
@property(readonly,strong,nonatomic) OCDataSource *drivesDataSource; //!< ALL drives
@property(readonly,strong,nonatomic) OCDataSource *subscribedDrivesDataSource; //!< Drives the user is subscribed to
@property(readonly,strong,nonatomic) OCDataSource *disabledDrivesDataSource; //!< Drives that are disabled
@property(readonly,strong,nonatomic) OCDataSource *personalDriveDataSource; //!< Personal drive
@property(readonly,strong,nonatomic) OCDataSource *shareJailDriveDataSource; //!< Shares Jail drive
@property(readonly,strong,nonatomic) OCDataSource *projectDrivesDataSource; //!< Spaces the user is subscribed to (applies filter on .subscribedDrivesDataSource)

#pragma mark - Sharing data sources (on-demand)
// On-demand data sources require constant polling or other additional overhead - they are only updated when they have subscribers
// Therefore subscriptions should not be "hoarded" on on-demand data sources, but only be kept around for as long as needed - and then terminated.
@property(readonly,strong,nonatomic) OCDataSource *sharedWithMePendingDataSource;
@property(readonly,strong,nonatomic) OCDataSource *sharedWithMeAcceptedDataSource;  //!< Contents same as the Shared Jail drive
@property(readonly,strong,nonatomic) OCDataSource *sharedWithMeDeclinedDataSource;

@property(readonly,strong,nonatomic) OCDataSource *sharedByMeDataSource;
@property(readonly,strong,nonatomic) OCDataSource *sharedByMeGroupedDataSource;
@property(readonly,strong,nonatomic) OCDataSource *sharedByLinkDataSource;

@property(copy,nullable,nonatomic) OCCoreShareJailQueryCustomizer shareJailQueryCustomizer; //!< If sharedWithMeAcceptedDataSource contents is provided by a query on the Shares Jail, this block is applied to customize its sorting/filtering.

@property(class,readonly,nonatomic) NSComparator sharesSortComparator; //!< NSComparator sorting shares by name, then recipient

#pragma mark - Special datasources (on-demand)
// On-demand data sources require constant polling or other additional overhead - they are only updated when they have subscribers
// Therefore subscriptions should not be "hoarded" on on-demand data sources, but only be kept around for as long as needed - and then terminated.
@property(readonly,strong,nonatomic) OCDataSource *favoritesDataSource;
@property(readonly,strong,nonatomic) OCDataSource *availableOfflineItemPoliciesDataSource;
@property(readonly,strong,nonatomic) OCDataSource *availableOfflineFilesDataSource;

@end

NS_ASSUME_NONNULL_END
