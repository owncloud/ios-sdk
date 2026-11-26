//
//  OCActivityManager.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 25.01.19.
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
#import "OCActivity.h"
#import "OCLogTag.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCActivityManager : NSObject <OCLogTagging>

#pragma mark - Init
- (instancetype)initWithUpdateNotificationName:(NSString *)updateNotificationName;

#pragma mark - Update notifications
@property(readonly,nonatomic) NSNotificationName activityUpdateNotificationName;

#pragma mark - Access
@property(readonly,nonatomic) NSArray <OCActivity *> *activities;
- (nullable OCActivity *)activityForIdentifier:(OCActivityIdentifier)activityIdentifier;

#pragma mark - Updating
- (void)update:(OCActivityUpdate *)update;

@end

extern NSString *OCActivityManagerNotificationUserInfoUpdatesKey; 	  //!< UserInfo key that contains an array of dictionaries providing info on the activity updates:

extern NSString *OCActivityManagerUpdateTypeKey; 	//!< the type of the update [OCActivityUpdateType]
extern NSString *OCActivityManagerUpdateActivityKey; 	//!< the updated activity object [OCActivity]

NS_ASSUME_NONNULL_END
