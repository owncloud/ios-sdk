//
//  OCCore+Internal.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 04.04.18.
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
#import "OCCoreItemListTask.h"
#import "OCShareQuery.h"

typedef NS_ENUM(NSUInteger, OCCoreDataSourcePollType)
{
	OCCoreDataSourcePollTypeAll,
	OCCoreDataSourcePollTypeFavorites
};

@interface OCCore (Internal)

// MARK: - Managed
- (void)setIsManaged:(BOOL)isManaged;

// MARK: - Queue
- (void)queueBlock:(dispatch_block_t)block;
- (void)queueBlock:(dispatch_block_t)block allowInlining:(BOOL)allowInlining;
- (void)queueConnectivityBlock:(dispatch_block_t)block;

// MARK: - Busy count
- (void)beginActivity:(NSString *)description; //!< Indicates an activity has been started that needs to finish before the core can be stopped (description only for debugging purposes, should match the one in -endActivity:)
- (void)endActivity:(NSString *)description; //!< Indicates an activity has stopped that needed to be finished before the core could be stopped (description only for debugging purposes, should match the one in -beginActivity:)

// MARK: - Convenience
- (OCDatabase *)database;

// MARK: - Sync Engine
- (void)queueSyncEvent:(OCEvent *)event sender:(id)sender;

// MARK: - Event target tools
- (OCEventTarget *)_eventTargetWithCoreSelector:(SEL)selector userInfo:(NSDictionary *)userInfo ephermalUserInfo:(NSDictionary *)ephermalUserInfo;

// MARK: - Attempt Connect
- (void)_attemptConnect;

// MARK: - Inter-Process change notification/handling
- (void)postIPCChangeNotification;
- (void)_checkForChangesByOtherProcessesAndUpdateQueries;
- (void)_replayChangesSinceSyncAnchor:(OCSyncAnchor)fromSyncAnchor;

// MARK: - Share queries
- (void)startShareQuery:(OCShareQuery *)shareQuery;
- (void)reloadShareQuery:(OCShareQuery *)shareQuery;
- (void)stopShareQuery:(OCShareQuery *)shareQuery;

- (void)_pollNextShareQuery;

// MARK: - Data sources
- (void)unsubscribeFromPollingDatasourcesTimer:(OCCoreDataSourcePollType)pollType withForcedStop:(BOOL)force;
- (void)_updateSharedWithMeQueryForceStop:(BOOL)forceStop;
- (void)_updateAllSharedByMeQueryForceStop:(BOOL)forceStop;

@end
