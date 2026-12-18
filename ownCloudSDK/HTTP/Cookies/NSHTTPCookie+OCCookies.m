//
//  NSHTTPCookie+OCCookies.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.08.19.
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

#import "NSHTTPCookie+OCCookies.h"

@implementation NSHTTPCookie (OCCookies)

- (BOOL)shouldApplyForURL:(NSURL *)url expired:(BOOL * _Nullable)outCookieExpired
{
	NSHTTPCookie *cookie = self;
	NSDate *expiresDate = nil;
	BOOL forbidden = NO;

	// Check expiry date
	if ((expiresDate = cookie.expiresDate) != nil)
	{
		// Not a session cookie (those don't have expiresDates)
		if ([expiresDate timeIntervalSinceNow] <= 0)
		{
			if (outCookieExpired != NULL)
			{
				*outCookieExpired = YES;
			}
			forbidden = YES;
		}
	}

	// Check secure
	if (!forbidden && cookie.secure)
	{
		// Secure cookies should only be transmitted over secure connections
		forbidden = ![url.scheme.lowercaseString hasSuffix:@"s"];
	}

	// Check ports
	if (!forbidden)
	{
		// Cookies are only limited to certain ports if a port (list) was provided (can also be empty, therefore we're checking for .count rather than nil)
		if (cookie.portList.count > 0)
		{
			NSNumber *urlPort;

			if ((urlPort = url.port) == nil)
			{
				urlPort = [url.scheme.lowercaseString hasSuffix:@"s"] ? @(443) : @(80);
			}

			forbidden = ![cookie.portList containsObject:urlPort];
		}
	}

	// Check domain
	if (!forbidden)
	{
		NSString *cookieDomain = cookie.domain;
		NSString *urlHost = url.host;

		if ([cookieDomain hasPrefix:@"."])
		{
			// Cookie domains starting with a dot match all subdomains and the domain itself
			forbidden = !([urlHost hasSuffix:cookieDomain] || [urlHost isEqual:[cookieDomain substringFromIndex:1]]);
		}
		else
		{
			// Cookie domains not starting with a dot only match the exact domain
			forbidden = ![urlHost isEqualToString:cookieDomain];
		}
	}

	// Check path
	if (!forbidden)
	{
		// Cookie should be sent for all requests to its path and all requests whose path is prefixed with the cookie's path
		forbidden = ![url.path hasPrefix:cookie.path];
	}

	return (!forbidden);
}

@end
