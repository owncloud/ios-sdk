//
//  NSString+OCFormatting.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.09.18.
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

#import "NSString+OCFormatting.h"

@implementation NSString (OCFormatting)

- (NSString *)leftPaddedMinLength:(NSUInteger)minWidth
{
	if (self.length < minWidth)
	{
		return ([self stringByPaddingToLength:minWidth withString:@" " startingAtIndex:0]);
	}

	return (self);
}

- (NSString *)rightPaddedMinLength:(NSUInteger)minWidth
{
	if (self.length < minWidth)
	{
		return ([[@"" stringByPaddingToLength:minWidth-self.length withString:@" " startingAtIndex:0] stringByAppendingString:self]);
	}

	return (self);
}

- (NSString *)leftPaddedMaxLength:(NSUInteger)maxWidth
{
	NSString *paddedString = [self leftPaddedMinLength:maxWidth];

	if (paddedString.length > maxWidth)
	{
		return ([[paddedString substringWithRange:NSMakeRange(0, maxWidth-1)] stringByAppendingString:@"…"]);
	}

	return (paddedString);
}

- (NSString *)rightPaddedMaxLength:(NSUInteger)maxWidth
{
	NSString *paddedString = [self rightPaddedMinLength:maxWidth];

	if (paddedString.length > maxWidth)
	{
		return ([@"…" stringByAppendingString:[paddedString substringWithRange:NSMakeRange(paddedString.length-maxWidth+1, maxWidth-1)]]);
	}

	return (paddedString);
}

@end
