//
//  OCEventTarget.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 07.02.18.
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

@interface OCEventTarget : NSObject <NSSecureCoding>
{
	OCEventHandlerIdentifier _eventHandlerIdentifier;

	NSDictionary *_userInfo;
	NSDictionary *_ephermalUserInfo;
}

@property(nullable,readonly) OCEventHandlerIdentifier eventHandlerIdentifier; //!< Identifies the event handler to target by identifier. Can be retrieved via +[OCEvent eventHandlerWithIdentifier:].
@property(nullable,readonly) NSDictionary *userInfo; //!< "Permanent" storage for use by the sender. All contents must be serializable via NSSecureCoding.
@property(nullable,readonly) NSDictionary *ephermalUserInfo; //!< "Ephermal" storage for use by the sender. Can contain any contents (including blocks), but sender shouldn't rely on getting it back. It will be lost f.ex. for requests on background sessions if the app is terminated before the request finishes.

+ (instancetype)eventTargetWithEventHandlerIdentifier:(OCEventHandlerIdentifier)eventHandlerIdentifier userInfo:(nullable NSDictionary *)userInfo ephermalUserInfo:(nullable NSDictionary *)ephermalUserInfo; //!< Creates a new event target using an event handler identifier, userInfo and ephermalUserInfo. See the property descriptions for more information on these.

+ (instancetype)eventTargetWithEphermalEventHandlerBlock:(OCEventHandlerBlock)eventHandlerBlock userInfo:(nullable NSDictionary *)userInfo ephermalUserInfo:(nullable NSDictionary *)ephermalUserInfo; //!< Creates a new event target based on an ephermal handler block. Breaks if the app is saved and restored. Do not use unless absolutely necessary.

- (void)handleEvent:(OCEvent *)event sender:(id)sender; //!< Resolves the eventHandlerIdentifier and sends the event to the resolved event handler. Subclasses can use different mechanisms (like f.ex. deliver the event to a block it keeps).

- (void)handleError:(NSError *)error type:(OCEventType)type uuid:(nullable OCEventUUID)uuid sender:(id)sender; //!< Convenience method that builds an OCEvent with the provided error and sends it to the event target.

@end

NS_ASSUME_NONNULL_END
