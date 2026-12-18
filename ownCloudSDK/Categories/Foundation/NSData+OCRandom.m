//
//  NSData+OCRandom.m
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

#import <Security/Security.h>

#import "NSData+OCRandom.h"
#import "OCLogger.h"

@implementation NSData (OCRandom)

+ (instancetype)dataWithRandomByteCount:(NSUInteger)randomByteCount
{
	NSMutableData *randomBytesData = nil;

	if (randomByteCount > 0)
	{
		if ((randomBytesData = [[NSMutableData alloc] initWithLength:randomByteCount]) != nil)
		{
			int secError;

			if ((secError = SecRandomCopyBytes(kSecRandomDefault, randomByteCount, randomBytesData.mutableBytes)) != errSecSuccess)
			{
				OCLogError(@"Failed to create %lu random bytes with secError=%d", randomByteCount, secError);
				randomBytesData = nil;
			}
		}
		else
		{
			OCLogError(@"Couldn't allocate %lu bytes for random bytes", randomByteCount);
		}
	}

	return (randomBytesData);
}

@end
