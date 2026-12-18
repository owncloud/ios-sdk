//
//  NSURL+OCURLQueryParameterExtensions.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 25.02.18.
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

NS_ASSUME_NONNULL_BEGIN

@interface NSURL (OCURLQueryParameterExtensions)

- (nullable NSURL *)urlByModifyingQueryParameters:(nullable NSMutableArray <NSURLQueryItem *> *(^)(NSMutableArray <NSURLQueryItem *> *queryItems))queryItemsAction;

- (nullable NSURL *)urlByAppendingQueryParameters:(NSDictionary<NSString *,NSString *> *)parameters replaceExisting:(BOOL)replaceExisting;

@property(readonly,nullable) NSDictionary <NSString *,NSString *> *queryParameters;

@property(readonly) NSString *hostAndPort;

@property(readonly,nullable) NSURL *rootURL; //!< Returns just scheme + host, f.ex. "https://owncloud.com/" for "https://owncloud.com/about/"

@end

NS_ASSUME_NONNULL_END
