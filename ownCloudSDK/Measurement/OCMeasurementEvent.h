//
//  OCMeasurementEvent.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 22.04.21.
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

typedef NSString* OCMeasurementEventIdentifier;
typedef NSTimeInterval OCMeasurementEventReference;

typedef NS_ENUM(NSInteger, OCMeasurementEventProgress)
{
	OCMeasurementEventProgressUndetermined = -1,
	OCMeasurementEventProgressStarted = 0,
	OCMeasurementEventProgressComplete = 100
};

NS_ASSUME_NONNULL_BEGIN

@interface OCMeasurementEvent : NSObject

@property(readonly) NSTimeInterval timestamp;
@property(readonly) OCMeasurementEventIdentifier identifier;
@property(readonly,nullable) NSString *message;
@property(readonly) OCMeasurementEventProgress progress;

@property(assign) OCMeasurementEventReference relatedEventReference;

+ (instancetype)eventWithIdentifier:(OCMeasurementEventIdentifier)eventIdentifier message:(nullable NSString *)message;
+ (instancetype)eventWithIdentifier:(OCMeasurementEventIdentifier)eventIdentifier message:(nullable NSString *)message progress:(OCMeasurementEventProgress)progress;
+ (instancetype)eventWithIdentifier:(OCMeasurementEventIdentifier)eventIdentifier message:(nullable NSString *)message progress:(OCMeasurementEventProgress)progress relatedEventReference:(OCMeasurementEventReference)relatedEventReference;

@end

NS_ASSUME_NONNULL_END
