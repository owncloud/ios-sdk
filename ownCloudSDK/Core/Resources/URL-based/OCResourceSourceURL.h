//
//  OCResourceSourceURL.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 22.05.23.
//  Copyright © 2023 ownCloud GmbH. All rights reserved.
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

#import "OCResourceSource.h"
#import "OCTypes.h"

NS_ASSUME_NONNULL_BEGIN

typedef OCHTTPRequest * _Nonnull (^OCResourceSourceURLHTTPRequestCustomizer)(OCHTTPRequest *httpRequest);

@interface OCResourceSourceURL : OCResourceSource

- (void)provideResourceForRequest:(OCResourceRequest *)request url:(NSURL *)url eTag:(nullable OCFileETag)eTag customizeRequest:(nullable OCResourceSourceURLHTTPRequestCustomizer)requestCustomizer resultHandler:(OCResourceSourceResultHandler)resultHandler;

@end

NS_ASSUME_NONNULL_END
