//
//  OCDataSourceArray.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 22.03.22.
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

#import "OCDataSource.h"
#import "OCDataTypes.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCDataSourceArray : OCDataSource
{
	NSMapTable<OCDataItemReference,id<OCDataItem>> *_itemsByReference;
	NSMapTable<OCDataItemReference,OCDataItemVersion> *_versionsByReference;
}

@property(copy,nullable) OCDataItemHasChildrenProvider dataItemHasChildrenProvider;
@property(assign,nonatomic) BOOL trackItemVersions; //!< If YES, tracks versions internally, allowing to detect/track changes to the same object

- (instancetype)initWithItems:(nullable NSArray<id<OCDataItem>> *)items;

- (void)setItems:(nullable NSArray<id<OCDataItem>> *)items updated:(nullable NSSet<id<OCDataItem>> *)updatedItems; //!< Uses item IDs to populate the data source
- (void)setVersionedItems:(nullable NSArray<id<OCDataItem,OCDataItemVersioning>> *)items; //!< Uses item versions and item IDs to populate the data source

@end

NS_ASSUME_NONNULL_END
