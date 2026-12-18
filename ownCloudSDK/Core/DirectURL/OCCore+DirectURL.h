//
//  OCCore+DirectURL.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 01.07.19.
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

#import "OCCore.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCCore (DirectURL)

/**
 Provide Direct URL for item fit for streaming. If a local copy exists, can also provide a file URL.

 @param item The item for which the direct URL should be provided.
 @param allowFileURL If YES, allows the return of a file:// URL if the file exists locally.
 @param completionHandler Completion handler to receive any error, the direct URL and a set of HTTP auth headers (if needed).
 */
- (void)provideDirectURLForItem:(OCItem *)item allowFileURL:(BOOL)allowFileURL completionHandler:(void(^)(NSError * _Nullable error, NSURL * _Nullable url, NSDictionary<NSString*,NSString*> * _Nullable httpAuthHeaders))completionHandler;

@end

NS_ASSUME_NONNULL_END
