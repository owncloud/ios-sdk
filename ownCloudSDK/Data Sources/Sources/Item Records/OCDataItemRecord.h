//
//  OCDataItemRecord.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.03.22.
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

#import <Foundation/Foundation.h>
#import "OCDataTypes.h"

NS_ASSUME_NONNULL_BEGIN

@class OCDataSource;

@interface OCDataItemRecord : NSObject

@property(weak,nullable) OCDataSource *source;

@property(strong) OCDataItemReference reference;
@property(strong) OCDataItemType type;

@property(assign) BOOL hasChildren;

@property(strong,nullable) id<OCDataItem> item;

- (instancetype)initWithSource:(nullable OCDataSource *)source itemType:(OCDataItemType)type itemReference:(OCDataItemReference)itemRef hasChildren:(BOOL)hasChildren item:(nullable id<OCDataItem>)item;

- (instancetype)initWithSource:(nullable OCDataSource *)source item:(nullable id<OCDataItem>)item hasChildren:(BOOL)hasChildren;

- (void)retrieveItemWithCompletionHandler:(void(^)(NSError * _Nullable error, OCDataItemRecord * _Nullable record))completionHandler;

@end

NS_ASSUME_NONNULL_END
