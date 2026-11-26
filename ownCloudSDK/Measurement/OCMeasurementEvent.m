//
//  OCMeasurementEvent.m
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

#import "OCMeasurementEvent.h"

@implementation OCMeasurementEvent

+ (instancetype)eventWithIdentifier:(OCMeasurementEventIdentifier)eventIdentifier message:(nullable NSString *)message
{
	return ([[self alloc] initWithIdentifier:eventIdentifier message:message progress:OCMeasurementEventProgressUndetermined relatedEventTimestamp:0]);
}

+ (instancetype)eventWithIdentifier:(OCMeasurementEventIdentifier)eventIdentifier message:(nullable NSString *)message progress:(OCMeasurementEventProgress)progress
{
	return ([[self alloc] initWithIdentifier:eventIdentifier message:message progress:progress relatedEventTimestamp:0]);
}

+ (instancetype)eventWithIdentifier:(OCMeasurementEventIdentifier)eventIdentifier message:(nullable NSString *)message progress:(OCMeasurementEventProgress)progress relatedEventReference:(OCMeasurementEventReference)relatedEventReference
{
	return ([[self alloc] initWithIdentifier:eventIdentifier message:message progress:progress relatedEventTimestamp:relatedEventReference]);
}

- (instancetype)initWithIdentifier:(OCMeasurementEventIdentifier)eventIdentifier message:(nullable NSString *)message progress:(OCMeasurementEventProgress)progress relatedEventTimestamp:(OCMeasurementEventReference)relatedEventReference
{
	if ((self = [super init]) != nil)
	{
		_timestamp = NSDate.timeIntervalSinceReferenceDate;

		_identifier = eventIdentifier;
		_message = message;
		_progress = progress;
		_relatedEventReference = relatedEventReference;
	}

	return (self);
}

@end
