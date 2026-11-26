//
//  OCCoreManager.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 08.06.18.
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
#import "OCCore.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^OCCoreManagerOfflineOperation)(OCBookmark *bookmark, dispatch_block_t completionHandler); //!< Block performing an operation while no OCCore uses the bookmark. Call completionHandler when done.

@interface OCCoreManager : NSObject <OCLogTagging, OCProgressResolver>
{
	NSMutableDictionary <NSUUID *, OCCore *> *_coresByUUID;
	NSMutableDictionary <NSUUID *, NSNumber *> *_requestCountByUUID;

	NSMutableDictionary <NSUUID *, NSMutableArray<OCCoreManagerOfflineOperation> *> *_queuedOfflineOperationsByUUID;

	BOOL _postFileProviderNotifications;

	NSMutableDictionary <NSUUID *, dispatch_queue_t> *_adminQueueByUUID;

	NSMutableArray<OCCoreRunIdentifier> *_activeCoresRunIdentifiers;
	NSArray<OCCoreRunIdentifier> *_activeCoresRunIdentifiersReadOnly;
}

#pragma mark - Shared instance
@property(class, readonly, strong, nonatomic) OCCoreManager *sharedCoreManager;

@property(assign) BOOL postFileProviderNotifications;

@property(readonly, nonatomic, strong) NSArray<OCCoreRunIdentifier> *activeRunIdentifiers;

#pragma mark - Requesting and returning cores
- (void)requestCoreForBookmark:(OCBookmark *)bookmark setup:(nullable void(^)(OCCore * _Nullable core, NSError * _Nullable error))setupHandler completionHandler:(void (^)(OCCore * _Nullable core, NSError * _Nullable  error))completionHandler; //!< Request the core for this bookmark. The core is started as the first user requests it. The core has completed starting once the completionHandler was called.

- (void)returnCoreForBookmark:(OCBookmark *)bookmark completionHandler:(nullable dispatch_block_t)completionHandler; //!< Return the core for this bookmark. If all users have returned the core, it is stopped.

#pragma mark - Background session recovery
- (void)handleEventsForBackgroundURLSession:(NSString *)identifier completionHandler:(dispatch_block_t)completionHandler; //!< Call this from -[UIApplicationDelegate application:handleEventsForBackgroundURLSession:completionHandler:].

#pragma mark - Scheduling offline operations on cores
- (void)scheduleOfflineOperation:(OCCoreManagerOfflineOperation)offlineOperation forBookmark:(OCBookmark *)bookmark; //!< Schedules an offline operation on a bookmark. Executed only when no core is using the bookmark.

@end

NS_ASSUME_NONNULL_END
