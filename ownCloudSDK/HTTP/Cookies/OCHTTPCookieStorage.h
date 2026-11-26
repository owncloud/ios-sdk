//
//  OCHTTPCookieStorage.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.08.19.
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
#import "OCHTTPResponse.h"
#import "OCHTTPRequest.h"
#import "NSHTTPCookie+OCCookies.h"
#import "OCKeyValueStore.h"
#import "OCLogger.h"

NS_ASSUME_NONNULL_BEGIN

@class OCHTTPPipeline;

typedef BOOL(^OCHTTPCookieStorageCookieFilter)(NSHTTPCookie *cookie); //!< Cookie storage filter block: cookies for which YES is returned are used, a NO return value discards it.

@interface OCHTTPCookieStorage : NSObject <OCLogTagging>

@property(nullable,copy) OCHTTPCookieStorageCookieFilter cookieFilter;

//@property(nullable,readonly,strong) OCKeyValueStore *keyValueStore;
//@property(nullable,readonly,strong) OCKeyValueStoreKey storageKey;
//
//#pragma mark - Init
//- (instancetype)initWithKeyValueStore:(nullable OCKeyValueStore *)keyValueStore key:(nullable OCKeyValueStoreKey)storageKey;

#pragma mark - HTTP
- (void)addCookiesForPipeline:(nullable OCHTTPPipeline *)pipeline partitionID:(nullable OCHTTPPipelinePartitionID)partitionID toRequest:(OCHTTPRequest *)request;
- (void)extractCookiesForPipeline:(nullable OCHTTPPipeline *)pipeline partitionID:(nullable OCHTTPPipelinePartitionID)partitionID fromResponse:(OCHTTPResponse *)response;

#pragma mark - Storage
- (void)storeCookies:(NSArray<NSHTTPCookie *> *)cookies forPipeline:(nullable OCHTTPPipeline *)pipeline partitionID:(nullable OCHTTPPipelinePartitionID)partitionID;
- (nullable NSArray<NSHTTPCookie *> *)retrieveCookiesForPipeline:(OCHTTPPipeline *)pipeline partitionID:(OCHTTPPipelinePartitionID)partitionID url:(NSURL *)url;

- (void)removeCookiesWithFilter:(nullable OCHTTPCookieStorageCookieFilter)cookieFilter;

@end

NS_ASSUME_NONNULL_END
