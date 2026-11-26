//
//  OCVault+Prepopulation.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.06.21.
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

#import "OCVault.h"
#import "OCDAVRawResponse.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCVault (Prepopulation)

- (nullable NSProgress *)prepopulateDatabaseWithRawResponse:(OCDAVRawResponse *)davRawResponse progressHandler:(nullable void(^)(NSUInteger folderCount, NSUInteger fileCount))progressHandler completionHandler:(void (^)(NSError *_Nullable error))completionHandler;

- (nullable NSProgress *)prepopulateDatabaseWithInputStream:(NSInputStream *)davInputStream basePath:(NSString *)basePath progressHandler:(nullable void(^)(NSUInteger folderCount, NSUInteger fileCount))progressHandler completionHandler:(void (^)(NSError *_Nullable error))completionHandler;

- (nullable NSProgress *)retrieveMetadataWithCompletionHandler:(void(^)(NSError *_Nullable error, OCDAVRawResponse *_Nullable davRawResponse))completionHandler;
- (nullable NSProgress *)streamMetadataWithCompletionHandler:(void(^)(NSError *_Nullable error, NSInputStream *_Nullable inputStream, NSString *_Nullable basePath))completionHandler;

- (nullable NSError *)eraseDavRawResponses;

@end

NS_ASSUME_NONNULL_END
