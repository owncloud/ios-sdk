//
//  OCConnection+Users.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 10.03.18.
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

#import "OCConnection.h"
#import "OCUser.h"
#import "NSError+OCError.h"
#import "OCConnection+GraphAPI.h"
#import "OCMacros.h"

@implementation OCConnection (Users)

#pragma mark - User info
- (NSProgress *)retrieveLoggedInUserWithCompletionHandler:(void(^)(NSError *error, OCUser *loggedInUser))completionHandler
{
	return ([self retrieveLoggedInUserWithRequestCustomization:nil completionHandler:completionHandler]);
}

- (NSProgress *)retrieveLoggedInUserWithRequestCustomization:(void(^)(OCHTTPRequest *request))requestCustomizer completionHandler:(void(^)(NSError *error, OCUser *loggedInUser))completionHandler
{
	if (self.useDriveAPI && !self.isKiteworksServer && (requestCustomizer == nil)) {
		// Use Graph API (has no support for request customizer for now, but can be added later)
		return ([self retrieveLoggedInGraphUserWithCompletionHandler:^(NSError * _Nullable error, OCUser * _Nullable user) {
			if (error != nil)
			{
				completionHandler(error, user);
			}
			else
			{
				// Retrieve and add the permissions for the current user
				[self retrievePermissionsListForUser:user withCompletionHandler:^(NSError * _Nullable error, OCUserPermissions * _Nullable userPermissions) {
					if (error == nil)
					{
						user.permissions = userPermissions;
					}

					completionHandler(nil, user);
				}];
			}
		}]);
	}

	OCHTTPRequest *request;
	NSProgress *progress = nil;

	request = [OCHTTPRequest requestWithURL:[self URLForEndpoint:OCConnectionEndpointIDUser options:nil]];
	request.requiredSignals = [NSSet setWithObject:OCConnectionSignalIDAuthenticationAvailable];

	[request setValue:@"json" forParameter:@"format"];

	if (requestCustomizer != nil)
	{
		requestCustomizer(request);
	}

	progress = [self sendRequest:request ephermalCompletionHandler:^(OCHTTPRequest *request, OCHTTPResponse *response, NSError *error) {
		if (error != nil)
		{
			completionHandler(error, nil);
		}
		else
		{
			NSError *jsonError = nil;
			NSDictionary *userInfoReturnDict;
			NSDictionary *userInfoDict = nil;

			if ((userInfoReturnDict = [response bodyConvertedDictionaryFromJSONWithError:&jsonError]) != nil)
			{
				userInfoDict = OCTypedCast(OCTypedCast(OCTypedCast(userInfoReturnDict, NSDictionary)[@"ocs"], NSDictionary)[@"data"], NSDictionary);
			}

			if (userInfoDict != nil)
			{
				#define IgnoreNull(obj) ([obj isKindOfClass:[NSNull class]] ? nil : obj)

				OCUser *user;

				user = [OCUser userWithUserName:IgnoreNull(userInfoDict[@"id"])
						    displayName:IgnoreNull(userInfoDict[@"display-name"])
						       isRemote:NO];
				user.emailAddress = IgnoreNull(userInfoDict[@"email"]);

				completionHandler(nil, user);
			}
			else
			{
				completionHandler((jsonError!=nil) ? jsonError : OCError(OCErrorResponseUnknownFormat), nil);
			}
		}
	}];

	return (progress);
}

@end
