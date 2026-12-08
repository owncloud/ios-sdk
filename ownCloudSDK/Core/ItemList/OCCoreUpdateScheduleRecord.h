//
//  OCCoreUpdateScheduleRecord.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.09.21.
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
#import "OCAppIdentity.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCCoreUpdateScheduleRecord : NSObject <NSSecureCoding>
{
	NSMutableDictionary<OCAppComponentIdentifier, NSDate *> *_lastTimestampByComponents;
}

@property(class,strong,nonatomic,readonly) NSArray<OCAppComponentIdentifier> *prioritizedComponents;

@property(strong,nullable) NSString *lastCheckComponent;
@property(strong,nullable) NSDate *lastCheckBegin;
@property(strong,nullable) NSDate *lastCheckEnd;

@property(assign) NSTimeInterval pollInterval;

@property(readonly,strong,nullable) NSDictionary<OCAppComponentIdentifier, NSDate *> *lastTimestampByComponents;

- (void)beginCheck;
- (void)endCheck;

- (void)updateComponentTimestamp;

- (nullable NSDate *)nextDateByBeginAndEndDate;
- (nullable NSDate *)nextDateByPrioritizedComponents:(NSString * _Nullable * _Nullable)outComponent;

//- (nullable NSDate *)nextUpdateAttemptDate; //!< Returns the date at which to re-attempt updating. If updating should be attempted immediately, returns nil.

@end

NS_ASSUME_NONNULL_END
