//
//  NSString+OCVersionCompare.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 26.04.18.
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

#import "NSString+OCVersionCompare.h"

@implementation NSString (OCVersionCompare)

- (NSComparisonResult)compareVersionWith:(NSString *)otherVersion
{
	NSArray <NSString *> *selfVersionParts = [self componentsSeparatedByString:@"."];
	NSArray <NSString *> *otherVersionParts = [otherVersion componentsSeparatedByString:@"."];
	NSUInteger comparePartsCount = MIN(selfVersionParts.count, otherVersionParts.count);

	for (NSUInteger i=0; i<comparePartsCount; i++)
	{
		NSInteger selfVersionDigit = selfVersionParts[i].integerValue;
		NSInteger otherVersionDigit = otherVersionParts[i].integerValue;

		if (selfVersionDigit > otherVersionDigit)
		{
			return (NSOrderedDescending);
		}
		else if (selfVersionDigit < otherVersionDigit)
		{
			return (NSOrderedAscending);
		}
	}

	for (NSUInteger i=comparePartsCount; i < selfVersionParts.count; i++)
	{
		if (selfVersionParts[i].integerValue != 0)
		{
			return (NSOrderedDescending);
		}
	}

	for (NSUInteger i=comparePartsCount; i < otherVersionParts.count; i++)
	{
		if (otherVersionParts[i].integerValue != 0)
		{
			return (NSOrderedAscending);
		}
	}

	return (NSOrderedSame);
}

@end
