//
//  OCFile.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 21.06.18.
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

#import "OCFile.h"

@implementation OCFile

#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (instancetype)initWithCoder:(NSCoder *)decoder
{
	if ((self = [super init]) != nil)
	{
		_fileID = [decoder decodeObjectOfClass:[NSString class] forKey:@"fileID"];
		_eTag = [decoder decodeObjectOfClass:[NSString class] forKey:@"eTag"];

		_item = [decoder decodeObjectOfClass:[OCItem class] forKey:@"item"];
		_checksum = [decoder decodeObjectOfClass:[OCChecksum class] forKey:@"checksum"];
		_url = [decoder decodeObjectOfClass:[NSURL class] forKey:@"url"];

		_claim = [decoder decodeObjectOfClass:[OCClaim class] forKey:@"claim"];
	}

	return (self);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
	[coder encodeObject:_fileID forKey:@"fileID"];
	[coder encodeObject:_eTag forKey:@"eTag"];

	[coder encodeObject:_item forKey:@"item"];
	[coder encodeObject:_checksum forKey:@"checksum"];
	[coder encodeObject:_url forKey:@"url"];

	[coder encodeObject:_claim forKey:@"claim"];
}

@end
