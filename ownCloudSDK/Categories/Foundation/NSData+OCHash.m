//
//  NSData+OCHash.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 28.02.18.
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

#import "NSData+OCHash.h"
#import <CommonCrypto/CommonCrypto.h>

@implementation NSData (OCHash)

#define CreateAndReturnHashData(digestFunction,digestLength) \
	UInt8 digest[digestLength]; \
	digestFunction(self.bytes, (CC_LONG)self.length, (unsigned char*)&digest); \
	return ([NSData dataWithBytes:&digest length:(NSUInteger)digestLength])

- (NSData *)sha1Hash
{
	CreateAndReturnHashData(CC_SHA1, CC_SHA1_DIGEST_LENGTH);
}

- (NSData *)sha256Hash
{
	CreateAndReturnHashData(CC_SHA256, CC_SHA256_DIGEST_LENGTH);
}

- (NSString *)asHexStringWithSeparator:(NSString *)separator
{
	return ([self asHexStringWithSeparator:separator lowercase:NO]);
}

- (NSString *)asHexStringWithSeparator:(NSString *)separator lowercase:(BOOL)lowercase
{
	NSMutableString *hexString = [NSMutableString stringWithCapacity:(self.length * 3)];

	[self enumerateByteRangesUsingBlock:^(const void * _Nonnull bytes, NSRange byteRange, BOOL * _Nonnull stop) {
		UInt8 *p_bytes = (UInt8 *)bytes;

		if (lowercase)
		{
			for (NSUInteger idx=0;idx<byteRange.length;idx++)
			{
				if (((byteRange.location+idx) != 0) && (separator!=nil))
				{
					[hexString appendFormat:@"%@%02x", separator, p_bytes[idx]];
				}
				else
				{
					[hexString appendFormat:@"%02x", p_bytes[idx]];
				}
			}
		}
		else
		{
			for (NSUInteger idx=0;idx<byteRange.length;idx++)
			{
				if (((byteRange.location+idx) != 0) && (separator!=nil))
				{
					[hexString appendFormat:@"%@%02X", separator, p_bytes[idx]];
				}
				else
				{
					[hexString appendFormat:@"%02X", p_bytes[idx]];
				}
			}
		}
	}];
	
	return (hexString);
}

- (NSString *)asFingerPrintString
{
	return ([self asHexStringWithSeparator:@" "]);
}

@end
