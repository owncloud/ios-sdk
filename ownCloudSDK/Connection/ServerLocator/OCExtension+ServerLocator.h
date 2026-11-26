//
//  OCExtension+ServerLocator.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 09.11.21.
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

#import "OCServerLocator.h"
#import "OCExtension.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCExtension (ServerLocator)

+ (instancetype)serverLocatorExtensionWithIdentifier:(OCServerLocatorIdentifier)identifier locations:(NSArray <OCExtensionLocationIdentifier> *)locationIdentifiers metadata:(nullable OCExtensionMetadata)metadata provider:(OCServerLocator * _Nullable(^)(OCExtension *extension, OCExtensionContext *context, NSError * _Nullable * _Nullable error))provider;

@end

NS_ASSUME_NONNULL_END
