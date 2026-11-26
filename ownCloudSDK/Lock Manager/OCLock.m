//
//  OCLock.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 04.02.21.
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

#import "OCLock.h"
#import "OCLockManager.h"

@implementation OCLock

- (instancetype)initWithIdentifier:(OCLockResourceIdentifier)resourceIdentifier
{
	if ((self = [super init]) != nil)
	{
		_identifier = NSUUID.UUID.UUIDString;
		_resourceIdentifier = resourceIdentifier;

		[self keepAlive:YES];
	}

	return (self);
}

- (BOOL)isValid
{
	if ((_expirationDate == nil) ||
	   ((_expirationDate != nil) && ([_expirationDate timeIntervalSinceNow] <= 0.0)))
	{
		return (NO);
	}

	return (YES);
}

- (BOOL)keepAlive:(BOOL)force
{
	if (force || (_expirationDate.timeIntervalSinceNow < (OCLockExpirationInterval * 0.8)))
	{
		_expirationDate = [NSDate dateWithTimeIntervalSinceNow:OCLockExpirationInterval];

		return (YES);
	}

	return (NO);
}

- (void)releaseLock
{
	[self.manager releaseLock:self];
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
		_identifier = [coder decodeObjectOfClass:NSString.class forKey:@"identifier"];
		_resourceIdentifier = [coder decodeObjectOfClass:NSString.class forKey:@"resourceIdentifier"];
		_expirationDate = [coder decodeObjectOfClass:NSDate.class forKey:@"expirationDate"];
	}

	return (self);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
	[coder encodeObject:_identifier forKey:@"identifier"];
	[coder encodeObject:_resourceIdentifier forKey:@"resourceIdentifier"];
	[coder encodeObject:_expirationDate forKey:@"expirationDate"];
}

@end

const NSTimeInterval OCLockExpirationInterval = 4.0;
