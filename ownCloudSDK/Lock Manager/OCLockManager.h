//
//  OCLockManager.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 04.02.21.
//  Copyright © 2021 ownCloud GmbH. All rights reserved.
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
#import "OCLock.h"
#import "OCKeyValueStore.h"

NS_ASSUME_NONNULL_BEGIN

@class OCLockRequest;

@interface OCLockManager : NSObject

@property(class,nonatomic,readonly,strong) OCLockManager *sharedLockManager;

#pragma mark - Individual instances
- (instancetype)initWithKeyValueStore:(OCKeyValueStore *)keyValueStore;

#pragma mark - Locking
- (void)requestLock:(OCLockRequest *)lockRequest; //!< Requests a lock, allowing to coordinate changes across processes.
- (void)releaseLock:(OCLock *)lock; //!< Releases an acquired lock

@end

extern OCKeyValueStoreKey OCKeyValueStoreKeyManagedLocks;

NS_ASSUME_NONNULL_END
