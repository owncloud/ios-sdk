//
//  OCMeasurement.h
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
#import "OCClassSettings.h"
#import "OCMeasurementEvent.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, OCMeasurementState)
{
	OCMeasurementStateInitialized,
	OCMeasurementStateStarted,
	OCMeasurementStateTerminated
};

typedef NSString* OCMeasurementIdentifier;

@class OCMeasurement;

@protocol OCMeasurementHost <NSObject>
- (nullable OCMeasurement *)hostedMeasurement;
@end

@interface OCMeasurement : NSObject <OCClassSettingsSupport, OCLogTagging>

@property(strong,readonly) OCMeasurementIdentifier identifier;

@property(assign) OCMeasurementState state;
@property(strong,nullable) NSString *title;

@property(readonly) NSTimeInterval startTimeSinceReferenceDate;
@property(readonly) NSTimeInterval endTimeSinceReferenceDate;

@property(assign) BOOL autoSummarize;

+ (nullable instancetype)measurementWithTitle:(nullable NSString *)title;

- (OCMeasurementEventReference)emitEvent:(OCMeasurementEvent *)event;

- (void)start;
- (void)terminate;
- (void)logIfNeeded:(BOOL)ifNeeded;

@end

@interface NSObject (MeasurementExtractor)
- (nullable OCMeasurement *)extractedMeasurement;
- (void)attachMeasurement:(nullable OCMeasurement *)measurement;
- (void)detachMeasurement:(nullable OCMeasurement *)measurement;
@end

#define OCMeasureEventBegin(host,eventID,storeEventRef,Message) OCMeasurementEventReference storeEventRef = [[host extractedMeasurement] emitEvent:[OCMeasurementEvent eventWithIdentifier:eventID message:(Message) progress:OCMeasurementEventProgressStarted]]
#define OCMeasureEventEnd(host,eventID,relatedEventRef,Message) [[host extractedMeasurement] emitEvent:[OCMeasurementEvent eventWithIdentifier:eventID message:(Message) progress:OCMeasurementEventProgressComplete relatedEventReference:relatedEventRef]]

#define OCMeasureEvent(host,eventID,Message) [[host extractedMeasurement] emitEvent:[OCMeasurementEvent eventWithIdentifier:eventID message:(Message)]]
#define OCMeasureEventProgress(host,eventID,Message,Progress) [[host extractedMeasurement] emitEvent:[OCMeasurementEvent eventWithIdentifier:eventID message:(Message) progress:Progress]]
#define OCMeasureStart(host) [[host extractedMeasurement] start]
#define OCMeasureTerminate(host) [[host extractedMeasurement] terminate]
#define OCMeasureLog(host) [[host extractedMeasurement] logIfNeeded:YES]

extern OCClassSettingsIdentifier OCClassSettingsIdentifierMeasurements;
extern OCClassSettingsKey OCClassSettingsKeyMeasurementsEnabled;

NS_ASSUME_NONNULL_END
