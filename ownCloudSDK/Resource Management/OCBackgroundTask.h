//
//  OCBackgroundTask.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.04.19.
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
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class OCBackgroundTask;

typedef void(^OCBackgroundTaskExpirationHandler)(OCBackgroundTask *task);

@interface OCBackgroundTask : NSObject

@property(assign) UIBackgroundTaskIdentifier identifier;
@property(readonly,strong) NSString *name;

@property(assign) BOOL started;

@property(readonly,copy) OCBackgroundTaskExpirationHandler expirationHandler;

+ (instancetype)backgroundTaskWithName:(nullable NSString *)name expirationHandler:(OCBackgroundTaskExpirationHandler)expirationHandler;

- (instancetype)initWithName:(nullable NSString *)name expirationHandler:(OCBackgroundTaskExpirationHandler)expirationHandler;

- (nullable instancetype)start;

- (void)end;
- (void)endWhenDeallocating:(id)object;

- (void)clearExpirationHandler;

@end

NS_ASSUME_NONNULL_END
