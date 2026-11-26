//
//  OCHTTPPipelineTaskMetrics.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 16.04.19.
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

NS_ASSUME_NONNULL_BEGIN

@interface OCHTTPPipelineTaskMetrics : NSObject <NSSecureCoding>

#pragma mark - Time metrics
@property(nullable,strong) NSDate *date; //!< Date the metrics were recorded
@property(nullable,strong) NSString *hostname; //!< Name of the host the metrics were recorded for

@property(nullable,strong) NSNumber *dnsTimeInterval; //!< Number of seconds it took to resolve the host name
@property(nullable,strong) NSNumber *connectTimeInterval; //!< Number of seconds it took to open the connection

@property(nullable,strong) NSNumber *requestSendTimeInterval; //!< Number of seconds it took to send the request
@property(nullable,strong) NSNumber *serverProcessingTimeInterval; //!< Number of seconds it took between the request was fully sent and the response started to be received
@property(nullable,strong) NSNumber *responseReceiveTimeInterval; //!< Number of seconds it took to transfer the response

#pragma mark - Time stamps
@property(nullable,strong) NSDate *responseStartDate; //!< Date the reponse started to be received

#pragma mark - Size metrics
@property(nullable,strong) NSNumber *totalRequestSizeBytes; //!< Total number of bytes of the request
@property(nullable,strong) NSNumber *totalResponseSizeBytes; //!< Total number of bytes of the response

+ (NSUInteger)lengthOfHeaderDictionary:(nullable NSDictionary<NSString *, NSString *> *)headerDict method:(nullable NSString *)method url:(nullable NSURL *)url;

#pragma mark - Computed properties
@property(nullable, readonly, nonatomic) NSNumber *receivedBytesPerSecond; //!< Number of bytes received per second
@property(nullable, readonly, nonatomic) NSNumber *sentBytesPerSecond; //!< Number of bytes sent per second

@property(nullable, readonly, nonatomic) NSNumber *totalTransferDuration; //!< Number of seconds a transfer took place (requestSendTimeInterval + responseReceiveTimeInterval)

@property(nullable, strong) NSString *compactSummary; //!< Optional, compact summary created from -[NSURLSessionTask compactSummaryWithTask:]

#pragma mark - Composition
- (instancetype)initWithURLSessionTaskMetrics:(NSURLSessionTaskMetrics *)urlSessionTaskMetrics;

- (void)addMetricsFromURLSessionTaskMetrics:(NSURLSessionTaskMetrics *)urlSessionTaskMetrics;
- (void)addTransferSizesFromURLSessionTask:(NSURLSessionTask *)urlSessionTask;

@end

NS_ASSUME_NONNULL_END
