//
//  OCSignal.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.09.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

#import "OCSignal.h"
#import "OCEvent.h"

@implementation OCSignal

+ (OCSignalUUID)generateUUID
{
	return (NSUUID.UUID.UUIDString);
}

- (instancetype)initWithUUID:(OCSignalUUID)uuid payload:(OCCodableDict)payload
{
	if ((self = [super init]) != nil)
	{
		_uuid = uuid;
		_payload = payload;
		_revision = OCSignalRevisionInitial;
		_terminatesConsumersAfterDelivery = YES;
	}

	return (self);
}

#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
	if ((self = [super init]) != nil)
	{
		_uuid = [coder decodeObjectOfClass:NSString.class forKey:@"uuid"];
		_payload = [coder decodeObjectOfClasses:OCEvent.safeClasses forKey:@"payload"];
		_revision = [coder decodeIntegerForKey:@"revision"];
		_terminatesConsumersAfterDelivery = [coder decodeBoolForKey:@"terminatesConsumersAfterDelivery"];
	}

	return (self);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
	[coder encodeObject:_uuid forKey:@"uuid"];
	[coder encodeObject:_payload forKey:@"payload"];
	[coder encodeInteger:_revision forKey:@"revision"];
	[coder encodeBool:_terminatesConsumersAfterDelivery forKey:@"terminatesConsumersAfterDelivery"];
}

@end
