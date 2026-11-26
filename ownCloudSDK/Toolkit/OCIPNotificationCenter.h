//
//  OCIPNotificationCenter.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 21.10.18.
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

NS_ASSUME_NONNULL_BEGIN

@class OCIPNotificationCenter;

typedef NSString* OCIPCNotificationName;
typedef void(^OCIPNotificationHandler)(OCIPNotificationCenter *notificationCenter, id observer, OCIPCNotificationName notificationName);

@interface OCIPNotificationCenter : NSObject
{
	CFNotificationCenterRef _darwinNotificationCenter;
	NSMutableDictionary <OCIPCNotificationName, NSMapTable<id, OCIPNotificationHandler> *> *_handlersByObserverByNotificationName;

	NSMutableDictionary <OCIPCNotificationName, NSNumber *> *_ignoreCountsByNotificationName;
}

@property(class,assign) BOOL loggingEnabled;

@property(strong,nonatomic,readonly,class) OCIPNotificationCenter *sharedNotificationCenter;

#pragma mark - Add/Remove notification observers
- (void)addObserver:(id)observer forName:(OCIPCNotificationName)name withHandler:(OCIPNotificationHandler)handler;

- (void)removeObserver:(id)observer forName:(OCIPCNotificationName)name;
- (void)removeAllObserversForName:(OCIPCNotificationName)name;

#pragma mark - Post notifications
- (void)postNotificationForName:(OCIPCNotificationName)name ignoreSelf:(BOOL)ignoreSelf;

@end

NS_ASSUME_NONNULL_END
