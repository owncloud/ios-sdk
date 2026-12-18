//
//  NSString+OCRandom.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 05.06.19.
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

#import "NSString+OCRandom.h"
#import "NSData+OCRandom.h"
#import "NSData+OCHash.h"
#import "OCLogger.h"

@implementation NSString (OCRandom)

+ (instancetype)stringWithRandomCharactersOfLength:(NSUInteger)length allowedCharacters:(NSString *)allowedCharacters
{
	NSString *returnString = nil;

	if ((length > 0) && (allowedCharacters.length > 1))
	{
		unichar *characters = NULL;

		if ((characters = calloc(length, sizeof(unichar))) != NULL)
		{
			NSString *randomHashString = nil;
			NSCharacterSet *allowedCharacterSet = [NSCharacterSet characterSetWithCharactersInString:allowedCharacters];

			size_t charsIdx = 0;

			while ((charsIdx < length) && ((randomHashString = [[NSData dataWithRandomByteCount:length] base64EncodedStringWithOptions:0]) != nil))
			{
				for (NSUInteger idx=0; (idx < randomHashString.length) && (charsIdx < length); idx++)
				{
					unichar character = [randomHashString characterAtIndex:idx];

					if (![allowedCharacterSet characterIsMember:character])
					{
						// Replacement character needed. Use modulo value to determine offset in allowedCharacters
						character = [allowedCharacters characterAtIndex:(character % allowedCharacters.length)];
					}

					characters[charsIdx] = character;
					charsIdx++;
				}
			}

			if (charsIdx == length)
			{
				returnString = [NSString stringWithCharacters:characters length:length];
			}

			free(characters);
		}
		else
		{
			OCLogError(@"Could not allocate memory for random string of length %lu", length);
		}
	}

	return (returnString);
}

@end
