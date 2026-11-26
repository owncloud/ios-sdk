//
//  OCGroup.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 01.03.19.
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

#import "OCGroup.h"
#import "OCMacros.h"
#import "GAGroup.h"
#import "GAIdentity.h"

@implementation OCGroup

+ (instancetype)groupWithIdentifier:(nullable OCGroupID)groupID name:(nullable NSString *)name;
{
	OCGroup *group = [self new];

	group.identifier = groupID;
	group.name = name;

	return (group);
}

+ (instancetype)groupWithGraphGroup:(GAGroup *)gaGroup
{
	return ([self groupWithIdentifier:gaGroup.identifier name:gaGroup.displayName]);
}

+ (instancetype)groupWithGraphIdentity:(GAIdentity *)gaIdentity
{
	return ([self groupWithIdentifier:gaIdentity.identifier name:gaIdentity.displayName]);
}

- (GAIdentity *)gaIdentity
{
	GAIdentity *identity = [GAIdentity new];
	identity.identifier = self.identifier;
	identity.displayName = self.name;
	return (identity);
}

#pragma mark - Comparison
- (NSUInteger)hash
{
	return ((_identifier.hash >> 1) ^ (_name.hash << 2));
}

- (BOOL)isEqual:(id)object
{
	OCGroup *otherGroup = OCTypedCast(object, OCGroup);

	if (otherGroup != nil)
	{
		#define compareVar(var) ((otherGroup->var == var) || [otherGroup->var isEqual:var])

		return (compareVar(_identifier) && compareVar(_name));
	}

	return (NO);
}

#pragma mark - Copying
- (id)copyWithZone:(NSZone *)zone
{
	OCGroup *group = [OCGroup new];

	group->_identifier = _identifier;
	group->_name = _name;

	return (group);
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
		_identifier = [decoder decodeObjectOfClass:[NSString class] forKey:@"identifier"];
		_name = [decoder decodeObjectOfClass:[NSString class] forKey:@"name"];
	}

	return (self);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
	[coder encodeObject:_identifier forKey:@"identifier"];
	[coder encodeObject:_name forKey:@"name"];
}

#pragma mark - Description
- (NSString *)description
{
	return ([NSString stringWithFormat:@"<%@: %p, identifier: %@, name: %@>", NSStringFromClass(self.class), self, _identifier, _name]);
}

@end
