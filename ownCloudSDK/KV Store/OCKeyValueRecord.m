//
//  OCKeyValueRecord.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 23.08.19.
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

#import "OCKeyValueRecord.h"
#import "OCLogger.h"
#import "OCKeyValueStack.h"

@implementation OCKeyValueRecord

- (instancetype)initWithValue:(id<NSSecureCoding>)value
{
	if ((self = [self init]) != nil)
	{
		_type = OCKeyValueRecordTypeValue;
		[self updateWithObject:value];
	}

	return (self);
}

- (instancetype)initWithKeyValueStack
{
	if ((self = [self init]) != nil)
	{
		_type = OCKeyValueRecordTypeStack;
		[self updateWithObject:[OCKeyValueStack new]];
	}

	return (self);
}

- (void)updateWithObject:(id<NSSecureCoding>)object
{
	@synchronized(self)
	{
		_seed = _seed + 1;

		_object = object;
		_data = (object != nil) ? [NSKeyedArchiver archivedDataWithRootObject:object] : nil;
	}
}

- (BOOL)updateFromRecord:(OCKeyValueRecord *)otherRecord
{
	if (otherRecord != nil)
	{
		if (otherRecord.seed != _seed) // != instead of > to cover integer overflows for frequently updated keys. The logic to avoid updating with outdated seeds is performed before this method is called.
		{
			// Update
			@synchronized(self)
			{
				@synchronized(otherRecord)
				{
					_seed = otherRecord.seed;
					_object = otherRecord.object;
					_data = otherRecord.data;
				}
			}

			return (YES);
		}
	}

	return (NO);
}

- (id<NSSecureCoding>)decodeObjectWithClasses:(NSSet<Class> *)decodeClasses
{
	@synchronized(self)
	{
		if ((_object == nil) && (_data != nil))
		{
			NSError *error = nil;

			if ((_object = [NSKeyedUnarchiver unarchivedObjectOfClasses:decodeClasses fromData:_data error:&error]) == nil)
			{
				if (error != nil)
				{
					OCLogError(@"Error decoding object from data: %@", error);
				}
			}
		}

		return (_object);
	}
}

#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (instancetype)initWithCoder:(NSCoder *)decoder
{
	if ((self = [self init]) != nil)
	{
		_seed = [decoder decodeIntegerForKey:@"seed"];
		_type = [decoder decodeIntegerForKey:@"type"];

		_data = [decoder decodeObjectOfClass:[NSData class] forKey:@"data"];
	}

	return (self);
}

- (void)encodeWithCoder:(NSCoder *)encoder
{
	[encoder encodeInteger:_seed forKey:@"seed"];
	[encoder encodeInteger:_type forKey:@"type"];

	[encoder encodeObject:_data  forKey:@"data"];
}

@end
