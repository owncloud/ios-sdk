//
//  OCPasswordPolicyRuleByteLength.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.02.24.
//  Copyright © 2024 ownCloud GmbH. All rights reserved.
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

#import "OCPasswordPolicyRuleByteLength.h"
#import "OCMacros.h"

@implementation OCPasswordPolicyRuleByteLength

+ (OCPasswordPolicyRuleByteLength *)defaultRule
{
	// According to https://owncloud.dev/services/frontend/#the-password-policy no limitations on the characters themselves need to be applied:
	// > Generally, a password can contain any UTF-8 characters, […].
	//
	// However, there's a maximum BYTE length that applies:
	// > Note that a password can have a maximum length of 72 bytes. Depending on the alphabet
	// > used, a character is encoded by 1 to 4 bytes, defining the maximum length of a password
	// > indirectly. While US-ASCII will only need one byte, Latin alphabets and also Greek or
	// > Cyrillic ones need two bytes. Three bytes are needed for characters in Chinese, Japanese
	// > and Korean etc.
	return ([[OCPasswordPolicyRuleByteLength alloc] initWithEncoding:NSUTF8StringEncoding maximumByteLength:72]);
}

- (instancetype)initWithEncoding:(NSStringEncoding)encoding maximumByteLength:(NSInteger)maximumByteLength
{
	if ((self = [super init]) != nil)
	{
		_encoding = encoding;
		_maximumByteLength = maximumByteLength;

		self.localizedDescription = OCLocalizedFormat(@"At most {{byteLength}} bytes.", @{ @"byteLength" : @(maximumByteLength).stringValue });
	}

	return (self);
}

- (NSString *)nameOfEncoding
{
	CFStringEncoding encoding = CFStringConvertNSStringEncodingToEncoding(self.encoding);

	if (encoding != kCFStringEncodingInvalidId)
	{
		CFStringRef encodingName = CFStringConvertEncodingToIANACharSetName(encoding);

		if (encodingName != NULL)
		{
			return ((__bridge NSString *)encodingName);
		}
	}

	return ([NSString stringWithFormat:@"unknown (%lu)", (unsigned long)self.encoding]);
}

- (NSString *)validate:(NSString *)password
{
	NSUInteger byteLength = [password lengthOfBytesUsingEncoding:self.encoding];

	if ((byteLength == 0) && (password.length > 0))
	{
		// Encoding can't be used to convert the string
		return (OCLocalizedFormat(@"Password can't be converted to {{encoding}}.", @{
			@"encoding" : [self nameOfEncoding]
		}));
	}
	else if (byteLength > self.maximumByteLength)
	{
		// Encoded string would exceed maximum number of bytes
		return (OCLocalizedFormat(@"Longer than {{byteLength}} bytes in {{encoding}} encoding.", (@{
			@"byteLength" : [@(_maximumByteLength) stringValue],
			@"encoding" : [self nameOfEncoding]
		})));
	}

	return (nil); // Success
}

@end
