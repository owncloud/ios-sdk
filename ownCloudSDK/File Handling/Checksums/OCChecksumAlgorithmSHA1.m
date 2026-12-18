//
//  OCChecksumAlgorithmSHA1.m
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

#import <CommonCrypto/CommonCrypto.h>

#import "OCChecksumAlgorithmSHA1.h"
#import "NSData+OCHash.h"

@implementation OCChecksumAlgorithmSHA1

OCChecksumAlgorithmAutoRegister

+ (OCChecksumAlgorithmIdentifier)identifier
{
	return (OCChecksumAlgorithmIdentifierSHA1);
}

- (OCChecksum *)computeChecksumForInputStream:(NSInputStream *)inputStream error:(NSError *__autoreleasing *)error
{
	OCChecksum *checksum = nil;
	NSInteger readLength = 0;
	size_t maxLength = 128 * 1024; // 128 KB
	void *readBuffer = NULL;

	if ((maxLength > 0) && ((readBuffer = calloc(1, maxLength)) != NULL))
	{
		UInt8 digest[CC_SHA1_DIGEST_LENGTH];
		CC_SHA1_CTX digestContext;

		CC_SHA1_Init(&digestContext);

		do
		{
			if ((readLength = [inputStream read:(uint8_t *)readBuffer maxLength:maxLength]) > 0)
			{
				CC_SHA1_Update(&digestContext, readBuffer, (CC_LONG)readLength);
			}
		} while(readLength > 0);

		CC_SHA1_Final((unsigned char *)&digest, &digestContext);

		if (readLength == -1)
		{
			if (error != NULL)
			{
				*error = inputStream.streamError;
			}
		}
		else
		{
			checksum = [[OCChecksum alloc] initWithAlgorithmIdentifier:OCChecksumAlgorithmIdentifierSHA1 checksum:[[NSData dataWithBytes:digest length:sizeof(digest)] asHexStringWithSeparator:nil lowercase:YES]];
		}

		free(readBuffer);
	}

	return (checksum);
}

@end

OCChecksumAlgorithmIdentifier OCChecksumAlgorithmIdentifierSHA1 = @"SHA1";
