//
//  OCDataSourceKVO.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 16.05.22.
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

#import "OCDataSourceArray.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSArray<id<OCDataItem>> * _Nullable (^OCDataSourceKVOItemUpdateHandler)(NSObject *object, NSString *keyPath, id _Nullable newValue, NSSet<id<OCDataItem>> * _Nullable * _Nullable outUpdatedItems);
typedef NSArray<id<OCDataItem,OCDataItemVersioning>> * _Nullable (^OCDataSourceKVOVersionedItemUpdateHandler)(NSObject *object, NSString *keyPath, id _Nullable newValue);

@interface OCDataSourceKVO : OCDataSourceArray

- (instancetype)initWithObject:(NSObject *)object keyPath:(NSString *)keyPath itemUpdateHandler:(OCDataSourceKVOItemUpdateHandler)itemUpdateHandler; //!< Create a data source based on the key-value observation of an object. The itemUpdateHandler returns an array of OCDataItems and a set of updated items via outUpdatedItems.

- (instancetype)initWithObject:(NSObject *)object keyPath:(NSString *)keyPath versionedItemUpdateHandler:(nullable OCDataSourceKVOVersionedItemUpdateHandler)versionedItemUpdateHandler; //!< Create a data source based on the key-value observation of an object. The versionedItemUpdateHandler returns an array of OCDataItems that also conform to OCDataItemVersioning. Passing nil will use the observation value as that array.

@end

NS_ASSUME_NONNULL_END
