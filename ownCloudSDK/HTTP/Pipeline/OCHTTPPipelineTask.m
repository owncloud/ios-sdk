//
//  OCHTTPPipelineTask.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 06.02.19.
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

#import "OCHTTPPipelineTask.h"
#import "OCHTTPResponse.h"
#import "OCMacros.h"

@implementation OCHTTPPipelineTask

@synthesize request = _request;
@synthesize requestData = _requestData;

@synthesize response = _response;
@synthesize responseData = _responseData;

#pragma mark - Init
- (instancetype)initWithRequest:(OCHTTPRequest *)request pipeline:(OCHTTPPipeline *)pipeline partition:(OCHTTPPipelinePartitionID)partitionID
{
	if ((self = [super init]) != nil)
	{
		self.pipelineID = pipeline.identifier;
		self.bundleID = pipeline.bundleIdentifier;

		self.urlSessionID = pipeline.urlSessionIdentifier;

		self.partitionID = partitionID;
		self.groupID = request.groupID;

		self.requestID = request.identifier;

		self.request = request;
	}

	return (self);
}

- (instancetype)initWithRowDictionary:(NSDictionary<NSString *,id<NSObject>> *)rowDictionary
{
	if ((self = [super init]) != nil)
	{
		_taskID = (id _Nonnull)rowDictionary[@"taskID"];

		_pipelineID = (id _Nonnull)rowDictionary[@"pipelineID"];
		_bundleID = (id _Nonnull)rowDictionary[@"bundleID"];

		_urlSessionID = (id _Nullable)OCSQLiteNullResolved(rowDictionary[@"urlSessionID"]);
		_urlSessionTaskID = (id _Nullable)OCSQLiteNullResolved(rowDictionary[@"urlSessionTaskID"]);

		_partitionID = (id _Nonnull)rowDictionary[@"partitionID"];
		_groupID = (id _Nullable)OCSQLiteNullResolved(rowDictionary[@"groupID"]);

		_state = [OCTypedCast(rowDictionary[@"state"], NSNumber) unsignedIntegerValue];

		_requestID = (id _Nonnull)rowDictionary[@"requestID"];
		_requestData = (id _Nonnull)rowDictionary[@"requestData"];
		_requestFinal = [OCTypedCast(rowDictionary[@"requestFinal"], NSNumber) boolValue];

		_responseData = (id _Nullable)OCSQLiteNullResolved(rowDictionary[@"responseData"]);
	}

	return (self);
}

- (OCHTTPResponse *)responseFromURLSessionTask:(NSURLSessionTask *)urlSessionTask
{
	OCHTTPResponse *response = nil;

	// Create a new response if none exists
	if ((response = self.response) == nil)
	{
		response = [[OCHTTPResponse alloc] initWithRequest:self.request HTTPError:nil];
		self.response = response;
	}

	// Fill response with data from NSHTTPURLResponse
	if ((response != nil) && (urlSessionTask != nil))
	{
		NSHTTPURLResponse *httpURLResponse;

		if ((httpURLResponse = OCTypedCast(urlSessionTask.response, NSHTTPURLResponse)) != nil)
		{
			response.httpURLResponse = httpURLResponse; // automatically popuplates headerFields and status
		}
	}

	// Fill response date from metrics.responseStartDate
	if ((response != nil) && (_metrics != nil) && (_metrics.responseStartDate != nil))
	{
		response.date = _metrics.responseStartDate;
	}

	return ((OCHTTPResponse * _Nonnull)response); // Working around a Static Analyzer bug that assumes [[OCHTTPResponse alloc] init] could return nil and triggers a false positive
}

#pragma mark - Serialized properties
#define RETURN_LAZY_DESERIALIZE(valueVar,dataVar) \
	if (valueVar == nil) \
	{ \
		if (dataVar != nil) \
		{ \
			valueVar = [NSKeyedUnarchiver unarchiveObjectWithData:dataVar]; \
		} \
	} \
	\
	dataVar = nil; \
	\
	return (valueVar)

#define RETURN_LAZY_SERIALIZE(valueVar,dataVar) \
	if (dataVar == nil) \
	{ \
		if (valueVar != nil) \
		{ \
			dataVar = [NSKeyedArchiver archivedDataWithRootObject:valueVar]; \
		} \
	} \
	return (dataVar)

#define SET_VALUE(value,valueVar,dataVar) \
		valueVar = value; \
		dataVar = nil

- (void)setRequestID:(OCHTTPRequestID)requestID
{
	_requestID = requestID;

	// A change of .requestID indicates a change to the request as well, so
	// drop the requestData to force re-creation
	if (self.request != nil)
	{
		_requestData = nil;
	}
}

// request & requestData
- (OCHTTPRequest *)request
{
	RETURN_LAZY_DESERIALIZE(_request, _requestData);
}

- (void)setRequest:(OCHTTPRequest *)request
{
	SET_VALUE(request, _request, _requestData);
}

- (NSData *)requestData
{
	RETURN_LAZY_SERIALIZE(_request, _requestData);
}

// response & responseData
- (OCHTTPResponse *)response
{
	RETURN_LAZY_DESERIALIZE(_response, _responseData);
}

- (void)setResponse:(OCHTTPResponse *)response
{
	SET_VALUE(response, _response, _responseData);
}

- (NSData *)responseData
{
	RETURN_LAZY_SERIALIZE(_response, _responseData);
}

- (NSString *)description
{
	return ([NSString stringWithFormat:@"<%@: %p, taskID: %@, pipelineID: %@, bundleID: %@, urlSessionID: %@, urlSessionTaskID: %@, urlSessionTask: %@, partitionID: %@, groupID: %@, state: %lu, requestID: %@, request: %@, response: %@, metrics: %@, finished: %d>", NSStringFromClass(self.class), self, _taskID, _pipelineID, _bundleID, _urlSessionID, _urlSessionTaskID, _urlSessionTask, _partitionID, _groupID, (unsigned long)_state, _requestID, [_request requestDescriptionPrefixed:NO], [_response responseDescriptionPrefixed:NO], _metrics, _finished]);
}

@end

NSString *OCHTTPPipelineTaskAnyBundleID = @"*";
