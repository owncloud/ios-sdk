//
//  OCConnection+OData.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 10.02.22.
//  Copyright © 2022 ownCloud GmbH. All rights reserved.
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

#import "OCConnection+OData.h"
#import "GAODataError.h"
#import "NSError+OCError.h"
#import "OCODataDecoder.h"

@implementation OCConnection (OData)

- (void)decodeODataResponse:(OCHTTPResponse *)response error:(nullable NSError *)error entityClass:(nullable Class)entityClass options:(nullable OCODataOptions)options completionHandler:(OCConnectionODataRequestCompletionHandler)completionHandler
{
	if (error != nil)
	{
		completionHandler(error, nil);
		return;
	}

	NSError *jsonError = nil;
	id jsonObj = nil;

	if ((jsonObj = [response bodyConvertedFromJSONWithError:&jsonError]) != nil)
	{
		OCODataResponse *decodedResponse = [OCODataDecoder decodeODataResponse:jsonObj entityClass:entityClass options:options];
		completionHandler(decodedResponse.error, [(NSNumber *)options[OCODataOptionKeyReturnODataResponse] boolValue] ? decodedResponse : decodedResponse.result);
	}
	else
	{
		completionHandler(jsonError, nil);
	}
}

- (NSProgress *)requestODataAtURL:(NSURL *)url requireSignals:(nullable NSSet<OCConnectionSignalID> *)requiredSignals selectEntityID:(nullable OCODataEntityID)selectEntityID selectProperties:(nullable NSArray<OCODataProperty> *)selectProperties filterString:(nullable OCODataFilterString)filterString parameters:(nullable NSDictionary<NSString *,NSString *> *)additionalParameters entityClass:(Class)entityClass options:(nullable OCODataOptions)options completionHandler:(nonnull OCConnectionODataRequestCompletionHandler)completionHandler
{
	OCHTTPRequest *request;
	NSProgress *progress = nil;
	NSString *urlSuffix = nil;
	OCHTTPRequestParameters requestParameters = [NSMutableDictionary new];

	// Select entity: "…/endpoint('entityID')"
	if ((selectEntityID != nil) && (selectEntityID.length > 0))
	{
		// urlSuffix = [NSString stringWithFormat:@"('%@')", selectEntityID]; // as per OData specification
		urlSuffix = [NSString stringWithFormat:@"/%@", selectEntityID]; // practically supported
	}

	if (urlSuffix != nil)
	{
		url = [NSURL URLWithString:[url.absoluteString stringByAppendingString:urlSuffix]];
	}

	// Select properties: "…/endpoint?$select=PropertyName1, PropertyName2"
	if ((selectProperties != nil) && (selectProperties.count > 0))
	{
		requestParameters[@"$select"] = [selectProperties componentsJoinedByString:@", "];
	}

	// Filter string: "…/endpoint?$filter=FirstName eq 'Scott'"
	if (filterString.length > 0)
	{
		requestParameters[@"$filter"] = filterString;
	}

	// Additional parameters
	if (additionalParameters.count > 0)
	{
		[requestParameters addEntriesFromDictionary:additionalParameters];
	}

	// Compose HTTP request
	request = [OCHTTPRequest requestWithURL:url];
	request.requiredSignals = requiredSignals; // self.actionSignals;
	if (requestParameters.count > 0)
	{
		request.parameters = requestParameters;
	}

	progress = [self sendRequest:request ephermalCompletionHandler:^(OCHTTPRequest *request, OCHTTPResponse *response, NSError *error) {
		[self decodeODataResponse:response error:error entityClass:entityClass options:options completionHandler:completionHandler];
	}];

	return (progress);
}

- (nullable NSProgress *)_sendODataObject:(id<GAGraphObject>)object atURL:(NSURL *)url withMethod:(OCHTTPMethod)httpMethod requireSignals:(nullable NSSet<OCConnectionSignalID> *)requiredSignals parameters:(nullable NSDictionary<NSString *,NSString *> *)additionalParameters responseEntityClass:(nullable Class)responseEntityClass completionHandler:(OCConnectionODataRequestCompletionHandler)completionHandler
{
	NSProgress *progress = nil;
	NSError *error = nil;
	GAGraphStruct graphStruct = nil;
	NSData *postData = nil;

	// Encode object to JSON
	graphStruct = [object encodeToGraphStructWithContext:nil error:&error];
	if (error != nil) {
		completionHandler(error, nil);
		return(nil);
	}
	if (graphStruct != nil)
	{
		postData = [NSJSONSerialization dataWithJSONObject:graphStruct options:0 error:&error];
		if (error != nil) {
			completionHandler(error, nil);
			return(nil);
		}
	}

	OCHTTPRequest *request;

	request = [OCHTTPRequest requestWithURL:url];
	request.method = httpMethod;
	request.requiredSignals = requiredSignals; // self.actionSignals;
	if (additionalParameters.count > 0)
	{
		request.parameters = [additionalParameters mutableCopy];
	}
	[request setValue:@"application/json" forHeaderField:OCHTTPHeaderFieldNameContentType];
	request.bodyData = postData;

	progress = [self sendRequest:request ephermalCompletionHandler:^(OCHTTPRequest *request, OCHTTPResponse *response, NSError *error) {
		[self decodeODataResponse:response error:error entityClass:((responseEntityClass != nil) ? responseEntityClass : object.class) options:nil completionHandler:completionHandler];
	}];

	return (progress);
}

- (nullable NSProgress *)createODataObject:(id<GAGraphObject>)object atURL:(NSURL *)url requireSignals:(nullable NSSet<OCConnectionSignalID> *)requiredSignals parameters:(nullable NSDictionary<NSString *,NSString *> *)additionalParameters responseEntityClass:(nullable Class)responseEntityClass completionHandler:(OCConnectionODataRequestCompletionHandler)completionHandler
{
	return ([self _sendODataObject:object atURL:url withMethod:OCHTTPMethodPOST requireSignals:requiredSignals parameters:additionalParameters responseEntityClass:responseEntityClass completionHandler:completionHandler]);
}

- (nullable NSProgress *)updateODataObject:(id<GAGraphObject>)object atURL:(NSURL *)url requireSignals:(nullable NSSet<OCConnectionSignalID> *)requiredSignals parameters:(nullable NSDictionary<NSString *,NSString *> *)additionalParameters responseEntityClass:(nullable Class)responseEntityClass completionHandler:(OCConnectionODataRequestCompletionHandler)completionHandler
{
	return ([self _sendODataObject:object atURL:url withMethod:OCHTTPMethodPATCH requireSignals:requiredSignals parameters:additionalParameters responseEntityClass:responseEntityClass completionHandler:completionHandler]);
}

@end

OCODataOptionKey OCODataOptionKeyReturnODataResponse = @"returnODataResponse";
OCODataOptionKey OCODataOptionKeyValueKey = @"valueKey";
