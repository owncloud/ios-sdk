//
//  OCHostSimulatorResponse.m
//  ownCloudSDKTests
//
//  Created by Felix Schwarz on 20.03.18.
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

#import "OCHostSimulatorResponse.h"
#import "OCHTTPRequest.h"

@implementation OCHostSimulatorResponse

+ (instancetype)responseWithURL:(NSURL *)url statusCode:(OCHTTPStatusCode)statusCode headers:(NSDictionary<NSString *,NSString *> *)headers contentType:(NSString *)contentType body:(NSString *)bodyString
{
	return ([self responseWithURL:url statusCode:statusCode headers:headers contentType:contentType bodyData:[bodyString dataUsingEncoding:NSUTF8StringEncoding]]);
}

+ (instancetype)responseWithURL:(NSURL *)url statusCode:(OCHTTPStatusCode)statusCode headers:(NSDictionary<NSString *,NSString *> *)headers contentType:(NSString *)contentType bodyData:(NSData *)bodyData;
{
	OCHostSimulatorResponse *simulatorResponse;
	NSMutableDictionary *mutableHeaders = [NSMutableDictionary dictionaryWithDictionary:((headers!=nil) ? headers : @{})];

	if (contentType != nil)
	{
		mutableHeaders[OCHTTPHeaderFieldNameContentType] = contentType;
	}

	mutableHeaders[OCHTTPHeaderFieldNameContentLength] = [@(bodyData.length) stringValue];

	simulatorResponse = [[OCHostSimulatorResponse alloc] init];
	simulatorResponse.url = url;
	simulatorResponse.statusCode = statusCode;
	simulatorResponse.httpHeaders = mutableHeaders;
	simulatorResponse.bodyData = bodyData;

	return (simulatorResponse);
}

- (NSHTTPURLResponse *)response
{
	if (_response == nil)
	{
		_response = [[NSHTTPURLResponse alloc] initWithURL:self.url statusCode:self.statusCode HTTPVersion:@"HTTP/1.1" headerFields:self.httpHeaders];
	}

	return (_response);
}

- (NSData *)bodyData
{
	if (_bodyData != nil)
	{
		return (_bodyData);
	}

	if (_bodyURL != nil)
	{
		return ([NSData dataWithContentsOfURL:_bodyURL]);
	}

	return (nil);
}

@end
