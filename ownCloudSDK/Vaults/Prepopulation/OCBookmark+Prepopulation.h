//
//  OCBookmark+Prepopulation.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 30.06.21.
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

#import <Foundation/Foundation.h>
#import "OCBookmark.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCBookmark (Prepopulation)

- (NSProgress *)prepopulateWithCompletionHandler:(void(^)(NSError *error))completionHandler;
- (NSProgress *)prepopulateWithStreamCompletionHandler:(void(^)(NSError *error))completionHandler;

@end

NS_ASSUME_NONNULL_END
