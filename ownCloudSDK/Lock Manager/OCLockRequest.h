//
//  OCLockRequest.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 06.02.21.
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

NS_ASSUME_NONNULL_BEGIN

@class OCLockRequest;

typedef void(^OCLockAcquiredHandler)(NSError * _Nullable error, OCLock * _Nullable lock);
typedef BOOL(^OCLockNeededHandler)(OCLockRequest *request);

@interface OCLockRequest : NSObject

@property(strong) OCLockResourceIdentifier resourceIdentifier;

@property(copy,nullable) OCLockNeededHandler lockNeededHandler; //!< Called before taking the opportunity to acquire the lock, to determine if the lock is actually still required.
@property(copy,nullable) OCLockAcquiredHandler acquiredHandler; //!< Called when the lock has been acquired.

@property(strong,nullable) OCLock *lock;

@property(assign) BOOL returnAfterFirstAttempt;
@property(assign) BOOL invalidated;

- (instancetype)initWithResourceIdentifier:(OCLockResourceIdentifier)resourceIdentifier acquiredHandler:(OCLockAcquiredHandler)acquiredHandler; //!< Requests the lock, calls acquiredHandler when it could be acquired, otherwise may never call.
- (instancetype)initWithResourceIdentifier:(OCLockResourceIdentifier)resourceIdentifier tryAcquireHandler:(OCLockAcquiredHandler)acquiredHandler; //!< Requests the lock, calls acquiredHandler after attempting to acquire the lock. Returns lock when locking is possible, otherwise returns error with code OCErrorLockInvalidated.

- (void)invalidate;

@end

NS_ASSUME_NONNULL_END
