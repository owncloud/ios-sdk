//
//  OCAvatar.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 29.09.20.
//  Copyright © 2022 ownCloud GmbH. All rights reserved.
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

#import "OCAvatar.h"

@implementation OCAvatar

+ (CGSize)defaultSize
{
	return (CGSizeMake(128,128));
}

#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
	[super encodeWithCoder:coder];

	[coder encodeObject:_uniqueUserIdentifier    	forKey:@"userIdentifier"];
	[coder encodeObject:_eTag		forKey:@"eTag"];
	[coder encodeObject:_timestamp		forKey:@"timestamp"];
}

- (instancetype)initWithCoder:(NSCoder *)decoder
{
	if ((self = [super initWithCoder:decoder]) != nil)
	{
		_uniqueUserIdentifier = [decoder decodeObjectOfClass:NSString.class forKey:@"userIdentifier"];
		_eTag = [decoder decodeObjectOfClass:NSString.class forKey:@"eTag"];
		_timestamp = [decoder decodeObjectOfClass:NSDate.class forKey:@"timestamp"];
	}

	return (self);
}

@end
