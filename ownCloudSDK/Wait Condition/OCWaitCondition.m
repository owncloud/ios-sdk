//
//  OCWaitCondition.m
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

#import "OCWaitCondition.h"

@implementation OCWaitCondition

@synthesize uuid = _uuid;

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_uuid = NSUUID.UUID;
	}

	return (self);
}

- (instancetype)withLocalizedDescription:(NSString *)localizedDescription
{
	self.localizedDescription = localizedDescription;

	return (self);
}

#pragma mark - Evaluation
- (void)evaluateWithOptions:(nullable OCWaitConditionOptions)options completionHandler:(OCWaitConditionEvaluationResultHandler)completionHandler
{
	completionHandler(OCWaitConditionStateProceed, NO, nil);
}

#pragma mark - Event handling
- (BOOL)handleEvent:(OCEvent *)event withOptions:(OCWaitConditionOptions)options sender:(id)sender
{
	return (NO);
}

#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (void)encodeWithCoder:(nonnull NSCoder *)coder
{
	[coder encodeObject:_uuid forKey:@"uuid"];
	[coder encodeObject:_localizedDescription forKey:@"localizedDescription"];
}

- (nullable instancetype)initWithCoder:(nonnull NSCoder *)decoder
{
	if ((self = [super init]) != nil)
	{
		_uuid = [decoder decodeObjectOfClass:NSUUID.class forKey:@"uuid"];
		_localizedDescription = [decoder decodeObjectOfClass:NSString.class forKey:@"localizedDescription"];
	}

	return (self);
}

@end

OCWaitConditionOption OCWaitConditionOptionCore = @"core";
OCWaitConditionOption OCWaitConditionOptionSyncRecord = @"syncRecord";
OCWaitConditionOption OCWaitConditionOptionSyncContext = @"syncContext";

OCEventUserInfoKey OCEventUserInfoKeyWaitConditionUUID = @"waitConditionUUID";
