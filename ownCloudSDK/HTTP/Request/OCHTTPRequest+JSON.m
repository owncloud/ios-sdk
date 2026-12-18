//
//  OCHTTPRequest+JSON.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 08.01.21.
//  Copyright © 2021 ownCloud GmbH. All rights reserved.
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

#import "OCHTTPRequest+JSON.h"

@implementation OCHTTPRequest (JSON)

+ (nullable instancetype)requestWithURL:(NSURL *)url jsonObject:(id)jsonObject error:(NSError * _Nullable * _Nullable)outError
{
	OCHTTPRequest *request = [self requestWithURL:url];
	NSError *error =nil;

	request.redirectPolicy = OCHTTPRequestRedirectPolicyHandleLocally;

	request.method = OCHTTPMethodPOST;
	error = [request setBodyWithJSON:jsonObject];

	if (outError != NULL)
	{
		*outError = error;
	}

	if (error != nil)
	{
		return (nil);
	}

	return (request);
}

- (nullable NSError *)setBodyWithJSON:(id)jsonObject
{
	NSError *error = nil;

	[self setValue:@"application/json" forHeaderField:OCHTTPHeaderFieldNameContentType];
	self.bodyData = [NSJSONSerialization dataWithJSONObject:jsonObject options:0 error:&error];

	return (error);
}

@end
