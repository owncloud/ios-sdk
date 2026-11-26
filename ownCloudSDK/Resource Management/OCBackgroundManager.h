//
//  OCBackgroundManager.h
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

@protocol OCBackgroundManagerDelegate <NSObject>

- (UIApplicationState)applicationState;

- (NSTimeInterval)backgroundTimeRemaining;

- (UIBackgroundTaskIdentifier)beginBackgroundTaskWithName:(nullable NSString *)taskName expirationHandler:(void(^ __nullable)(void))expirationHandler;
- (void)endBackgroundTask:(UIBackgroundTaskIdentifier)identifier;

@end

@class OCBackgroundTask;

@interface OCBackgroundManager : NSObject

@property(weak,nonatomic) id <OCBackgroundManagerDelegate> delegate; //!< Typically UIApplication.sharedApplication (not available in extensions)

#pragma mark - Shared instance
@property(class,readonly,nonatomic,strong) OCBackgroundManager *sharedBackgroundManager;

#pragma mark - State-based execution
@property(readonly) BOOL isBackgrounded;
@property(readonly,nonatomic) NSTimeInterval backgroundTimeRemaining;

- (void)scheduleBlock:(dispatch_block_t)block inBackground:(BOOL)inBackground; //!< Schedule a block for background or foreground execution. If the app is currently in that state, the block gets executed immediately. If the app is in a different state, the block is queued until the app returns to the desired state.

#pragma mark - Start and end background tasks
- (BOOL)startTask:(OCBackgroundTask *)task;
- (void)endTask:(OCBackgroundTask *)task;

@end

NS_ASSUME_NONNULL_END
