//
//  OCEventTarget.m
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

#import "OCEventTarget.h"
#import "OCLogger.h"

@interface OCEventTarget ()
{
	OCEventHandlerBlock _eventHandlerBlock;
}

@end

@implementation OCEventTarget

@synthesize eventHandlerIdentifier = _eventHandlerIdentifier;

@synthesize userInfo = _userInfo;
@synthesize ephermalUserInfo = _ephermalUserInfo;

#pragma mark - Init
+ (instancetype)eventTargetWithEventHandlerIdentifier:(OCEventHandlerIdentifier)eventHandlerIdentifier userInfo:(NSDictionary *)userInfo ephermalUserInfo:(NSDictionary *)ephermalUserInfo
{
	return ([[self alloc] initWithEventHandlerIdentifier:eventHandlerIdentifier userInfo:userInfo ephermalUserInfo:ephermalUserInfo]);
}

- (instancetype)initWithEventHandlerIdentifier:(OCEventHandlerIdentifier)eventHandlerIdentifier userInfo:(NSDictionary *)userInfo ephermalUserInfo:(NSDictionary *)ephermalUserInfo
{
	if ((self = [super init]) != nil)
	{
		_eventHandlerIdentifier = eventHandlerIdentifier;

		_userInfo = userInfo;
		_ephermalUserInfo = ephermalUserInfo;
	}
	
	return (self);
}

+ (instancetype)eventTargetWithEphermalEventHandlerBlock:(OCEventHandlerBlock)eventHandlerBlock userInfo:(NSDictionary *)userInfo ephermalUserInfo:(NSDictionary *)ephermalUserInfo
{
	return ([[self alloc] initWithEphermalEventHandlerBlock:eventHandlerBlock userInfo:userInfo ephermalUserInfo:ephermalUserInfo]);
}

- (instancetype)initWithEphermalEventHandlerBlock:(OCEventHandlerBlock)eventHandlerBlock userInfo:(NSDictionary *)userInfo ephermalUserInfo:(NSDictionary *)ephermalUserInfo
{
	if ((self = [super init]) != nil)
	{
		_eventHandlerBlock = [eventHandlerBlock copy];
		_userInfo = userInfo;
		_ephermalUserInfo = ephermalUserInfo;
	}

	return (self);
}

#pragma mark - Event handler
- (void)handleEvent:(OCEvent *)event sender:(id)sender
{
	if (_eventHandlerBlock == nil)
	{
		id <OCEventHandler> eventHandler = [OCEvent eventHandlerWithIdentifier:_eventHandlerIdentifier];

		if (eventHandler != nil)
		{
			[eventHandler handleEvent:event sender:sender];
		}
		else
		{
			OCLogError(@"DROPPING EVENT: event handler with identifier %@ not found - dropping event %@ from sender %@", _eventHandlerIdentifier, event, sender);
		}
	}
	else
	{
		_eventHandlerBlock(event, sender);
	}
}

#pragma mark - Convenience
- (void)handleError:(NSError *)error type:(OCEventType)type uuid:(nullable OCEventUUID)uuid sender:(id)sender
{
	OCEvent *event = [OCEvent eventForEventTarget:self type:type uuid:uuid attributes:nil];

	event.error = error;

	[self handleEvent:event sender:sender];
}

#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (instancetype)initWithCoder:(NSCoder *)decoder
{
	if ((self = [super init]) != nil)
	{
		_eventHandlerIdentifier = [decoder decodeObjectOfClass:[NSString class] forKey:@"eventHandlerIdentifier"];
		_userInfo = [decoder decodeObjectOfClasses:OCEvent.safeClasses forKey:@"userInfo"];
	}

	return (self);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
	[coder encodeObject:_eventHandlerIdentifier forKey:@"eventHandlerIdentifier"];
	[coder encodeObject:_userInfo forKey:@"userInfo"];
}

@end
