//
//  OCHTTPTypes.h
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

#import <Foundation/Foundation.h>
#import "OCHTTPStatus.h"
#import "OCCertificate.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSString* OCHTTPMethod NS_TYPED_ENUM;
typedef NSString* OCHTTPHeaderFieldName NS_TYPED_ENUM;
typedef NSDictionary<OCHTTPHeaderFieldName,NSString*>* OCHTTPStaticHeaderFields;
typedef NSMutableDictionary<OCHTTPHeaderFieldName,NSString*>* OCHTTPHeaderFields;
typedef NSMutableDictionary<NSString*,NSString*>* OCHTTPRequestParameters;

typedef float OCHTTPRequestPriority; // equivalent to NSURLSessionTaskPriority(Low|Default|High) with values of (0.25|0.5|0.75) respectively
typedef NSString* OCHTTPRequestID;
typedef NSString* OCHTTPRequestGroupID;

typedef NSString* OCHTTPPipelineID;
typedef NSString* OCHTTPPipelinePartitionID;
typedef NSNumber* OCHTTPPipelineTaskID;

typedef NS_ENUM(NSUInteger, OCHTTPPipelineTaskState)
{
	OCHTTPPipelineTaskStatePending,	//!< The task is pending scheduling in the NSURLSession
	OCHTTPPipelineTaskStateRunning, //!< The task is being executed in the NSURLSession
	OCHTTPPipelineTaskStateCompleted //!< The task was returned by the NSURLSession as completed
};

typedef NS_ENUM(NSUInteger, OCHTTPRequestInstruction)
{
	OCHTTPRequestInstructionDeliver,	//!< Deliver the request as usual
	OCHTTPRequestInstructionReschedule	//!< Stop processing of request and reschedule it
};

typedef NSString* OCConnectionSignalID NS_TYPED_ENUM;

@class OCHTTPRequest;
@class OCHTTPResponse;

typedef void(^OCHTTPRequestEphermalResultHandler)(OCHTTPRequest *request, OCHTTPResponse * _Nullable response, NSError * _Nullable error);
typedef void(^OCHTTPRequestEphermalStreamHandler)(OCHTTPRequest *request, OCHTTPResponse * _Nullable response, NSInputStream * _Nullable inputStream, NSError * _Nullable error);
typedef void(^OCConnectionCertificateProceedHandler)(BOOL proceed, NSError * _Nullable error);
typedef void(^OCConnectionEphermalRequestCertificateProceedHandler)(OCHTTPRequest *request, OCCertificate *certificate, OCCertificateValidationResult validationResult, NSError *certificateValidationError, OCConnectionCertificateProceedHandler proceedHandler);

NS_ASSUME_NONNULL_END

#import "OCHTTPRequest.h"
#import "OCHTTPResponse.h"

