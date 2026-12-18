//
//  OCCore+DirectURL.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 01.07.19.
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

#import "OCCore+DirectURL.h"
#import "NSError+OCError.h"
#import "OCMacros.h"

@implementation OCCore (DirectURL)

- (void)provideDirectURLForItem:(OCItem *)item allowFileURL:(BOOL)allowFileURL completionHandler:(void(^)(NSError * _Nullable error, NSURL * _Nullable url, NSDictionary<NSString*, NSString*> * _Nullable httpAuthHeaders))completionHandler
{
	NSError *error = nil;
	NSURL *url = nil;
	NSDictionary<NSString*, NSString*> *authHeaders = nil;

	if (item.type != OCItemTypeFile)
	{
		// Direct URLs can only be provided for files
		error = OCError(OCErrorFeatureNotSupportedForItem);
	}
	else
	{
		// Provide URL to local copy if one exists
		if (allowFileURL)
		{
			url = [self localCopyOfItem:item];
		}

		// Provide URL to file on server
		if (url == nil)
		{
			if ((item.path != nil) && ((url = [[self.connection URLForEndpoint:OCConnectionEndpointIDWebDAVRoot options:@{ OCConnectionEndpointURLOptionDriveID : OCNullProtect(item.driveID) }] URLByAppendingPathComponent:item.path]) != nil))
			{
				authHeaders = [self.connection.authenticationMethod authorizationHeadersForConnection:self.connection error:&error];
			}
			else
			{
				// URL could not be built (likely because user name is not available)
				error = OCError(OCErrorNotAvailableOffline);
			}
		}
	}

	completionHandler(error, ((error == nil) ? url : nil), ((error == nil) ? authHeaders : nil));
}

@end
