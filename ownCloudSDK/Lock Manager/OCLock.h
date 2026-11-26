//
//  OCLock.h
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

typedef NSString* OCLockResourceIdentifier;
typedef NSString* OCLockIdentifier;

@class OCLockManager;

NS_ASSUME_NONNULL_BEGIN

@interface OCLock : NSObject <NSSecureCoding>

@property(weak,nullable) OCLockManager *manager;

@property(readonly,strong,nonatomic) OCLockIdentifier identifier;
@property(readonly,strong,nonatomic) OCLockResourceIdentifier resourceIdentifier;

@property(strong,nullable) NSDate *expirationDate;
@property(copy,nullable) dispatch_block_t expirationHandler;

@property(readonly,nonatomic) BOOL isValid;

- (instancetype)initWithIdentifier:(OCLockResourceIdentifier)resourceIdentifier;
- (void)releaseLock;

#pragma mark - Internal API
- (BOOL)keepAlive:(BOOL)force; //!< Private API, has no effect outside OCLockManager

@end

extern const NSTimeInterval OCLockExpirationInterval;

NS_ASSUME_NONNULL_END
