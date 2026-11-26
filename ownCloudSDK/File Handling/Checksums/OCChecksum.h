//
//  OCChecksum.h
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

@class OCChecksum;

typedef NSString* OCChecksumHeaderString;
typedef NSString* OCChecksumAlgorithmIdentifier NS_TYPED_EXTENSIBLE_ENUM;
typedef NSString* OCChecksumString;

typedef void(^OCChecksumComputationCompletionHandler)(NSError *error, OCChecksum *computedChecksum);
typedef void(^OCChecksumVerificationCompletionHandler)(NSError *error, BOOL isValid, OCChecksum *actualChecksum);

@interface OCChecksum : NSObject <NSSecureCoding>
{
	OCChecksumAlgorithmIdentifier _algorithmIdentifier;
	OCChecksumString _checksum;
	OCChecksumHeaderString _headerString;
}

@property(readonly,strong) OCChecksumAlgorithmIdentifier algorithmIdentifier;
@property(readonly,strong) OCChecksumString checksum;

@property(readonly,strong,nonatomic) OCChecksumHeaderString headerString;

+ (instancetype)checksumFromHeaderString:(OCChecksumHeaderString)headerString;

- (instancetype)initFromHeaderString:(OCChecksumHeaderString)headerString;
- (instancetype)initWithAlgorithmIdentifier:(OCChecksumAlgorithmIdentifier)algorithmIdentifier checksum:(OCChecksumString)checksum;

#pragma mark - Computations
+ (void)computeForFile:(NSURL *)fileURL checksumAlgorithm:(OCChecksumAlgorithmIdentifier)algorithmIdentifier completionHandler:(OCChecksumComputationCompletionHandler)completionHandler;
- (void)verifyForFile:(NSURL *)fileURL completionHandler:(OCChecksumVerificationCompletionHandler)completionHandler;

@end
