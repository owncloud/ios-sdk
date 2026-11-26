//
//  OCItemPolicy.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 10.07.19.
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

#import "OCItemPolicy.h"

@implementation OCItemPolicy

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_uuid = NSUUID.UUID.UUIDString;
	}

	return (self);
}

- (instancetype)initWithKind:(OCItemPolicyKind)kind condition:(OCQueryCondition *)condition
{
	if ((self = [self init]) != nil)
	{
		_kind = kind;
		_condition = condition;
	}

	return (self);
}

- (instancetype)initWithKind:(OCItemPolicyKind)kind item:(OCItem *)item
{
	OCQueryCondition *condition = nil;

	switch (item.type)
	{
		case OCItemTypeCollection:
			if (item.driveID != nil)
			{
				condition = [OCQueryCondition where:OCItemPropertyNameLocationString startsWith:item.locationString];
			}
			else
			{
				condition = [OCQueryCondition where:OCItemPropertyNamePath startsWith:item.path];
			}
		break;

		case OCItemTypeFile:
			condition = [OCQueryCondition where:OCItemPropertyNameLocalID startsWith:item.localID];
		break;
	}

	return ([self initWithKind:kind condition:condition]);
}

#pragma mark - Secure coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (instancetype)initWithCoder:(NSCoder *)decoder
{
	if ((self = [self init]) != nil)
	{
		_uuid = [decoder decodeObjectOfClass:NSString.class forKey:@"uuid"];

		_identifier = [decoder decodeObjectOfClass:NSString.class forKey:@"identifier"];
		_policyDescription = [decoder decodeObjectOfClass:NSString.class forKey:@"policyDescription"];

		_location = [decoder decodeObjectOfClass:OCLocation.class forKey:@"location"];
		if (_location == nil)
		{
			OCPath path;

			if ((path = [decoder decodeObjectOfClass:NSString.class forKey:@"path"]) != nil)
			{
				_location = [OCLocation legacyRootPath:path];
			}
		}
		_localID = [decoder decodeObjectOfClass:NSString.class forKey:@"localID"];

		_kind = [decoder decodeObjectOfClass:NSString.class forKey:@"kind"];
		_condition = [decoder decodeObjectOfClass:OCQueryCondition.class forKey:@"condition"];

		_policyAutoRemovalMethod = [decoder decodeIntegerForKey:@"policyAutoRemovalMethod"];
		_policyAutoRemovalCondition = [decoder decodeObjectOfClass:OCQueryCondition.class forKey:@"policyAutoRemovalCondition"];
	}

	return (self);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
	OCItemPolicyUUID uuid = _uuid;

	if (uuid == nil)
	{
		// Add missing UUID when saving without modifying the live object
		uuid = NSUUID.UUID.UUIDString;
	}

	[coder encodeObject:uuid forKey:@"uuid"];

	[coder encodeObject:_identifier forKey:@"identifier"];
	[coder encodeObject:_policyDescription forKey:@"policyDescription"];

	[coder encodeObject:_location forKey:@"location"];
	[coder encodeObject:_localID forKey:@"localID"];

	[coder encodeObject:_kind forKey:@"kind"];
	[coder encodeObject:_condition forKey:@"condition"];

	[coder encodeInteger:_policyAutoRemovalMethod forKey:@"policyAutoRemovalMethod"];
	[coder encodeObject:_policyAutoRemovalCondition forKey:@"policyAutoRemovalCondition"];
}

@end

OCItemPolicyIdentifier OCItemPolicyIdentifierInternalPrefix = @"_sys.";
