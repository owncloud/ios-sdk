//
//  OCCoreManager+ItemResolution.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.02.21.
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

#import "OCCoreManager.h"
#import "OCBookmarkManager+ItemResolution.h"
#import "OCTypes.h"
#import "OCBookmark.h"
#import "OCItem.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCCoreManager (ItemResolution)

- (void)requestCoreForBookmarkWithItemWithLocalID:(OCLocalID)localID setup:(nullable void(^)(OCCore * _Nullable core, NSError * _Nullable error))setupHandler completionHandler:(void(^)(NSError * _Nullable error, OCCore * _Nullable core, OCItem * _Nullable item))completionHandler;

@end

NS_ASSUME_NONNULL_END
