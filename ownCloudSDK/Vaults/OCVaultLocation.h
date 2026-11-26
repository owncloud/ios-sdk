//
//  OCVaultLocation.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 26.04.22.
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
#import "OCBookmark.h"
#import "OCTypes.h"
#import "OCVFSTypes.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCVaultLocation : NSObject

@property(strong, nullable) OCBookmarkUUID bookmarkUUID;
@property(strong, nullable) OCDriveID driveID;
@property(strong, nullable) OCLocalID localID;

@property(assign)	    BOOL isVirtual;
@property(strong, nullable) OCVFSNodeID vfsNodeID;

@property(strong, nullable) NSArray<NSString *> *additionalPathElements;

#pragma mark - VFS item ID
- (nullable instancetype)initWithVFSItemID:(OCVFSItemID)vfsItemID;
@property(readonly,nonatomic) OCVFSItemID vfsItemID;

@end

NS_ASSUME_NONNULL_END
