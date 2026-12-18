//
//  OCHostSimulator+BuiltIn.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.10.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

#import "OCHostSimulator.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCHostSimulator (BuiltIn)

/// Host Simulator to test behaviour where a server redirects (with 302 or 307) to a separate endpoint to clear or set cookies
/// @param requestWithoutCookiesHandler Block that's called by the Host Simulator when it receives the first request without cookies.
/// @param requestForCookiesHandler Block that's called by the Host Simulator when it receives the first request to the set cookies endpoint.
/// @param vrequestWithCookiesHandler Block that's called by the Host Simulator when it receives the first request with cookies.
+ (instancetype)cookieRedirectSimulatorWithRequestWithoutCookiesHandler:(nullable dispatch_block_t)requestWithoutCookiesHandler requestForCookiesHandler:(nullable dispatch_block_t)requestForCookiesHandler requestWithCookiesHandler:(nullable dispatch_block_t)vrequestWithCookiesHandler;

@end

NS_ASSUME_NONNULL_END
