//
//  OCVFSTypes.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 02.05.22.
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
#import "OCLocation.h"
#import "OCTypes.h"

typedef NS_ENUM(NSInteger, OCVFSNodeType)
{
	OCVFSNodeTypeVirtualFolder, //!< Virtual folder node hosting child nodes
	OCVFSNodeTypeLocation, //!< Virtual node whose content is provided by a location
	OCVFSNodeTypeQuery //!< Virtual node whose content is provided by a query
};

//typedef id<NSObject> OCVFSOpaqueItem;
typedef NSString* OCVFSNodeID;

typedef NSString* OCVFSItemID NS_TYPED_EXTENSIBLE_ENUM; // The Virtual File System Item ID, used as NSFileProviderItemIdentifier (with OCVFSItemIDRoot being mapped to NSFileProviderRootContainerItemIdentifier)
/**
	Supported OCVFSItemID formats:
	- Root node:
		R

	- OCItem:
		I\[bookmarkUUID]\[driveID]\[localID]	// used for drive-based accounts
		I\[bookmarkUUID]\[localID] 		// used for OC10 accounts

	- OCVFSNode:
		V\[nodeID]
		V\[bookmarkUUID]\[driveID]
 */

NS_ASSUME_NONNULL_BEGIN

@protocol OCVFSItem <NSObject>

@property(readonly,nonatomic,nullable) OCVFSItemID vfsItemID;
@property(readonly,nonatomic,nullable) OCVFSItemID vfsParentItemID;
@property(readonly,nonatomic,nullable) NSString *vfsItemName;

@end

extern OCVFSItemID OCVFSItemIDRoot;

NS_ASSUME_NONNULL_END
