//
//  OCConnection+SharingLegacy.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 20.12.24.
//  Copyright © 2024 ownCloud GmbH. All rights reserved.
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
#import "OCXMLParser.h"
#import "OCFeatureAvailability.h"

// OC 10
#if OC_LEGACY_SUPPORT

NS_ASSUME_NONNULL_BEGIN

@interface OCSharingResponseStatus : NSObject <OCXMLObjectCreation>

@property(strong) NSString *status;
@property(strong) NSNumber *statusCode;

@property(strong) NSString *message;

@property(strong,nonatomic) NSError *error;

@end

@interface OCConnection (SharingLegacy)

// MARK: - Internal
- (NSArray<OCShare *> *)_parseSharesResponse:(OCHTTPResponse *)response data:(NSData *)responseData category:(OCShareCategory)shareCategory error:(NSError **)outError status:(OCSharingResponseStatus * _Nullable * _Nullable)outStatus statusErrorMapper:(NSError*(^)(OCSharingResponseStatus *status))statusErrorMapper;

// MARK: - Legacy implementations
- (nullable OCProgress *)legacyCreateShare:(OCShare *)share options:(nullable OCShareOptions)options resultTarget:(OCEventTarget *)eventTarget;
- (nullable OCProgress *)legacyUpdateShare:(OCShare *)share afterPerformingChanges:(void(^)(OCShare *share))performChanges resultTarget:(OCEventTarget *)eventTarget;

@end

NS_ASSUME_NONNULL_END

#endif /* OC_LEGACY_SUPPORT */
