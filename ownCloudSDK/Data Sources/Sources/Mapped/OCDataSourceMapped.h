//
//  OCDataSourceMapped.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.11.22.
//  Copyright © 2022 ownCloud GmbH. All rights reserved.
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

#import <ownCloudSDK/ownCloudSDK.h>

NS_ASSUME_NONNULL_BEGIN

@class OCDataSourceMapped;

typedef _Nullable id<OCDataItem>(^OCDataSourceMappedItemCreator)(OCDataSourceMapped *mappedSource, id<OCDataItem> fromItem);
typedef _Nonnull id<OCDataItem>(^OCDataSourceMappedItemUpdater)(OCDataSourceMapped *mappedSource, id<OCDataItem> fromItem, id<OCDataItem> mappedItem);
typedef void(^OCDataSourceMappedItemDestroyer)(OCDataSourceMapped *mappedSource, OCDataItemReference fromItemReference, id<OCDataItem> mappedItem);

@interface OCDataSourceMapped : OCDataSourceArray

@property(nullable,strong,nonatomic) OCDataSource *source;

- (instancetype)initWithItems:(nullable NSArray<id<OCDataItem>> *)items NS_UNAVAILABLE;

- (instancetype)initWithSource:(nullable OCDataSource *)source creator:(OCDataSourceMappedItemCreator)itemCreator updater:(nullable OCDataSourceMappedItemUpdater)updater destroyer:(nullable OCDataSourceMappedItemDestroyer)destroyer queue:(nullable dispatch_queue_t)queue;

@end

NS_ASSUME_NONNULL_END
