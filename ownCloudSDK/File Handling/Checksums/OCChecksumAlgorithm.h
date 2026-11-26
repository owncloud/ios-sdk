//
//  OCChecksumAlgorithm.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 21.06.18.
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

#import <Foundation/Foundation.h>
#import "OCChecksum.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCChecksumAlgorithm : NSObject

#pragma mark - Registration and lookup
+ (nullable OCChecksumAlgorithm *)algorithmForIdentifier:(OCChecksumAlgorithmIdentifier)identifier;
+ (void)registerAlgorithmClass:(Class)algorithm;

#pragma mark - Algorithm interface
@property(class,readonly,nonatomic) OCChecksumAlgorithmIdentifier identifier;

@property(class,readonly,nonatomic) dispatch_queue_t computationQueue;

- (void)computeChecksumForFileAtURL:(NSURL *)fileURL completionHandler:(OCChecksumComputationCompletionHandler)completionHandler;
- (void)verifyChecksum:(OCChecksum *)checksum forFileAtURL:(NSURL *)fileURL completionHandler:(OCChecksumVerificationCompletionHandler)completionHandler;

- (nullable OCChecksum *)computeChecksumForData:(NSData *)data error:(NSError * _Nullable * _Nullable)error; //!< Utility method invoking -computeChecksumForInputStream:error:

#pragma mark - Algorithm implementation
- (nullable OCChecksum *)computeChecksumForInputStream:(NSInputStream *)inputStream error:(NSError * _Nullable * _Nullable )error;

@end

NS_ASSUME_NONNULL_END

#define OCChecksumAlgorithmAutoRegister	+(void)load{ \
						[OCChecksumAlgorithm registerAlgorithmClass:self]; \
				       	}
