//
//  OCAuthenticationMethod+OCTools.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 26.02.18.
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

#import "OCAuthenticationMethod+OCTools.h"

@implementation OCAuthenticationMethod (OCTools)

+ (nullable NSString *)localizedNameForAuthenticationMethodIdentifier:(OCAuthenticationMethodIdentifier)identifier
{
	return ([OCAuthenticationMethod registeredAuthenticationMethodForIdentifier:identifier].name);
}

+ (NSString *)basicAuthorizationValueForUsername:(NSString *)username passphrase:(NSString *)passPhrase
{
	if (passPhrase == nil) { passPhrase = @""; }
	return ([NSString stringWithFormat:@"Basic %@", [[[NSString stringWithFormat:@"%@:%@", username, passPhrase] dataUsingEncoding:NSUTF8StringEncoding] base64EncodedStringWithOptions:0]]);
}

+ (NSArray <OCHTTPRequest *> *)detectionRequestsBasedOnWWWAuthenticateMethod:(NSString *)wwwAuthenticateMethod forConnection:(OCConnection *)connection
{
	NSURL *webDavEndpointURL;
	
	if ((webDavEndpointURL = [connection URLForEndpoint:OCConnectionEndpointIDWebDAV options:nil]) != nil)
	{
		OCHTTPRequest *request = [OCHTTPRequest requestWithURL:webDavEndpointURL];
		request.method = OCHTTPMethodPROPFIND;

		return (@[ request ]);
	}

	return(nil);
}

+ (void)detectAuthenticationMethodSupportBasedOnWWWAuthenticateMethod:(NSString *)wwwAuthenticateMethod forConnection:(OCConnection *)connection withServerResponses:(NSDictionary<NSURL *, OCHTTPRequest *> *)serverResponses completionHandler:(void(^)(OCAuthenticationMethodIdentifier identifier, BOOL supported))completionHandler
{
	BOOL methodDetected = NO;

	if ((serverResponses != nil) && (wwwAuthenticateMethod!=nil))
	{
		wwwAuthenticateMethod = [wwwAuthenticateMethod lowercaseString];
	
		for (OCHTTPRequest *detectionRequest in serverResponses.allValues)
		{
			NSString *wwwAuthenticateHeader;
			
			// wwwAuthenticateHeader is something like 'Bearer realm="ownCloud", Basic realm="ownCloud"'
			if ((wwwAuthenticateHeader = detectionRequest.httpResponse.headerFields[@"Www-Authenticate"]) != nil)
			{
				NSArray <NSString *> *components = [wwwAuthenticateHeader componentsSeparatedByString:@","];
				
				for (NSString *component in components)
				{
					if ([[[component stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] lowercaseString] hasPrefix:wwwAuthenticateMethod])
					{
						methodDetected = YES;
					}
				}
			}
		}
	}

	if (completionHandler!=nil)
	{
		completionHandler([self identifier], methodDetected);
	}
}


@end
