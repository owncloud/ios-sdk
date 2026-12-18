//
//  OCStatistic.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.10.22.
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

typedef NSString* OCStatisticUUID;

@interface OCStatistic : NSObject <OCDataItem, OCDataItemVersioning>

@property(readonly,strong) OCStatisticUUID uuid; //!< UUID of the statistic, random

@property(nullable,strong) NSString *label; //!< Label describing the statistic

@property(nullable,strong) NSNumber *itemCount;	//!< Number of items

@property(nullable,strong) NSNumber *fileCount; //!< Number of files
@property(nullable,strong) NSNumber *folderCount; //!< Number of folders

@property(nullable,strong) NSNumber *sizeInBytes; //!< Size in bytes
@property(nullable,readonly,nonatomic) NSString *localizedSize; //!< Localized string built from .sizeInBytes

@end

NS_ASSUME_NONNULL_END
