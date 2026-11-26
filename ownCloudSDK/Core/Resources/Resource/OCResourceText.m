//
//  OCResourceText.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 12.04.22.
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

#import "OCResourceText.h"
#import "OCDataTypes.h"

@implementation OCResourceText

#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (void)encodeWithCoder:(nonnull NSCoder *)coder
{
	[super encodeWithCoder:coder];

	[coder encodeObject:_text forKey:@"text"];
}

- (nullable instancetype)initWithCoder:(nonnull NSCoder *)coder
{
	if ((self = [super initWithCoder:coder]) != nil)
	{
		_text = [coder decodeObjectOfClass:NSString.class forKey:@"text"];
	}

	return (self);
}

#pragma mark - Data Item
- (OCDataItemType)dataItemType
{
	return (OCDataItemTypeTextResource);
}

- (OCDataItemReference)dataItemReference
{
	return (self.identifier);
}

- (OCDataItemVersion)dataItemVersion
{
	return (self.version);
}

@end
