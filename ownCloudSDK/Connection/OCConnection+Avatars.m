//
//  OCConnection+Avatars.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 29.09.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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
#import "OCAvatar.h"
#import "NSError+OCError.h"
#import "OCHTTPResponse+DAVError.h"

@implementation OCConnection (Avatars)

/*
	Endpoint notes:
	- the response has either of the following codes:
		- 200 OK: success (+ content and Content-Type)
		- 304 NOT MODIFIED: the avatar hasn't changed (ETag is the same as provided via If-None-Match header) (+ content and Content-Type)
		- 404 NOT FOUND: no avatar available
	- the response comes with an ETag that only changes when the avatar is changed
*/

- (nullable NSProgress *)retrieveAvatarForUser:(OCUser *)user existingETag:(nullable OCFileETag)eTag withSize:(CGSize)size completionHandler:(void(^)(NSError * _Nullable error, BOOL unchanged, OCAvatar * _Nullable avatar))completionHandler
{
	if (user.userName == nil) {
		completionHandler(OCError(OCErrorInvalidParameter), NO, nil);
		return(nil);
	}

	OCHTTPRequest *request;
	NSProgress *progress = nil;
	NSURL *avatarURL = [[[self URLForEndpoint:OCConnectionEndpointIDAvatars options:nil] URLByAppendingPathComponent:user.userName] URLByAppendingPathComponent:[@((NSInteger)size.width).stringValue stringByAppendingString:@".png"] isDirectory:NO];

	request = [OCHTTPRequest requestWithURL:avatarURL];
	request.requiredSignals = [NSSet setWithObject:OCConnectionSignalIDAuthenticationAvailable];

	if (eTag != nil)
	{
		[request addHeaderFields:@{
			@"If-None-Match" : eTag
		}];
	}

	progress = [self sendRequest:request ephermalCompletionHandler:^(OCHTTPRequest *request, OCHTTPResponse *response, NSError *error) {
		if (error != nil)
		{
			completionHandler(error, NO, nil);
			return;
		}

		switch (response.status.code)
		{
			case OCHTTPStatusCodeNOT_MODIFIED:
			case OCHTTPStatusCodeOK: {
				OCAvatar *avatar = [[OCAvatar alloc] init];

				avatar.uniqueUserIdentifier = user.uniqueIdentifier;
				avatar.eTag = response.headerFields[OCHTTPHeaderFieldNameETag];
				avatar.mimeType = response.contentType;
				avatar.data = response.bodyData;
				avatar.timestamp = [NSDate new];

				completionHandler(nil, (response.status.code == OCHTTPStatusCodeNOT_MODIFIED), avatar);
			}
			break;

			case OCHTTPStatusCodeNOT_FOUND:
				completionHandler(OCError(OCErrorResourceDoesNotExist), NO, nil);
			break;

			default: {
				NSError *responseError;

				if ((responseError = response.bodyParsedAsDAVError) == nil)
				{
					responseError = response.status.error;
				}

				completionHandler(responseError, NO, nil);
			}
			break;
		}
	}];

	return (progress);
}

@end
