//
//  OCWaitCondition.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 20.12.18.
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
#import "OCEvent.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, OCWaitConditionState)
{
	OCWaitConditionStateWait,	//!< The condition has not yet been made. Continue to wait.
	OCWaitConditionStateProceed,	//!< The condition has been met permanently. Proceed.
	OCWaitConditionStateFail,	//!< The condition has failed with an error. Resolve.
	OCWaitConditionStateDeschedule	//!< The condition is not met permanently. Deschedule action.
};

typedef NSString* OCWaitConditionOption;
typedef NSDictionary<OCWaitConditionOption,id>* OCWaitConditionOptions;
typedef void(^OCWaitConditionEvaluationResultHandler)(OCWaitConditionState state, BOOL conditionUpdated, NSError * _Nullable error);

@interface OCWaitCondition : NSObject <NSSecureCoding>
{
	NSUUID *_uuid;
}

@property(strong,readonly) NSUUID *uuid;
@property(nullable,strong,nonatomic,readonly) NSDate *nextRetryDate;

@property(nullable,strong) NSString *localizedDescription; //!< Localized description of what the wait condition is waiting for, for presentation in status overviews.

- (void)evaluateWithOptions:(nullable OCWaitConditionOptions)options completionHandler:(OCWaitConditionEvaluationResultHandler)completionHandler; //!< Evaluate the condition. Returns the outcome as state + error info.

- (BOOL)handleEvent:(OCEvent *)event withOptions:(OCWaitConditionOptions)options sender:(id)sender; //!< Handle OCEvent directed at this condition. Return NO if the waitCondition did not handle the event, YES if it did.

- (instancetype)withLocalizedDescription:(NSString *)localizedDescription;

@end

extern OCWaitConditionOption OCWaitConditionOptionCore; //!< Instance of OCCore.
extern OCWaitConditionOption OCWaitConditionOptionSyncRecord; //!< Sync Record this wait condition is relating to.
extern OCWaitConditionOption OCWaitConditionOptionSyncContext; //!< Sync Context (during event handling)

extern OCEventUserInfoKey OCEventUserInfoKeyWaitConditionUUID; //!< Key for wait condition UUID inside an OCEvent's userInfo.

NS_ASSUME_NONNULL_END
