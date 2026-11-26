//
//  OCPKCE.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 04.06.19.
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

#import "OCPKCE.h"
#import "NSString+OCRandom.h"
#import "NSData+OCHash.h"

@interface OCPKCE ()
{
	OCPKCECodeChallenge _codeChallenge;
}
@end

@implementation OCPKCE

#pragma mark - Init & Dealloc
- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_method = OCPKCEMethodS256;
	}

	return(self);
}

- (OCPKCECodeVerifier)codeVerifier
{
	@synchronized (self)
	{
		if (_codeVerifier == nil)
		{
			// Generate random verifier
			/*
			   RFC 7636:

			   code_verifier = high-entropy cryptographic random STRING using the
			   unreserved characters [A-Z] / [a-z] / [0-9] / "-" / "." / "_" / "~"
			   from Section 2.3 of [RFC3986], with a minimum length of 43 characters
			   and a maximum length of 128 characters.
			*/
   			_codeVerifier = [NSString stringWithRandomCharactersOfLength:128 allowedCharacters:@"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~"];
		}
	}

	return (_codeVerifier);
}

- (OCPKCECodeChallenge)codeChallenge
{
	@synchronized (self)
	{
		if (_codeChallenge == nil)
		{
			if ([_method isEqual:OCPKCEMethodPlain])
			{
				// RFC 7636: code_challenge = code_verifier
				_codeChallenge = self.codeVerifier;
			}
			else if ([_method isEqual:OCPKCEMethodS256])
			{
				/*
					RFC 7636:
					code_challenge = BASE64URL-ENCODE(SHA256(ASCII(code_verifier)))

					..

					To be concrete, example C# code implementing these functions is shown
					below.  Similar code could be used in other languages.

					static string base64urlencode(byte [] arg)
					{
						string s = Convert.ToBase64String(arg); // Regular base64 encoder
						s = s.Split('=')[0]; // Remove any trailing '='s
						s = s.Replace('+', '-'); // 62nd char of encoding
						s = s.Replace('/', '_'); // 63rd char of encoding
						return s;
					}

				*/
			 	// Regular base64 encoder
				_codeChallenge = [[[self.codeVerifier dataUsingEncoding:NSASCIIStringEncoding] sha256Hash] base64EncodedStringWithOptions:0];

				// Remove any trailing '='s
				while ([_codeChallenge hasSuffix:@"="])
				{
					_codeChallenge = [_codeChallenge substringWithRange:NSMakeRange(0,_codeChallenge.length-1)];
				}

				// 62nd char of encoding
				_codeChallenge = [_codeChallenge stringByReplacingOccurrencesOfString:@"+" withString:@"-"];

				// 63rd char of encoding
				_codeChallenge = [_codeChallenge stringByReplacingOccurrencesOfString:@"/" withString:@"_"];
			}
		}
	}

	return (_codeChallenge);
}

@end

OCPKCEMethod OCPKCEMethodPlain = @"plain";
OCPKCEMethod OCPKCEMethodS256 = @"S256";
