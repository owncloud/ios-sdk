//
//  OCShareTypes.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 17.12.24.
//  Copyright © 2024 ownCloud GmbH. All rights reserved.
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

typedef NS_ENUM(NSInteger, OCShareType)
{
	OCShareTypeUserShare = 0,
	OCShareTypeGroupShare = 1,
	OCShareTypeLink = 3,
	OCShareTypeGuest = 4,
	OCShareTypeRemote = 6,

	OCShareTypeUnknown = 255
};

typedef NSNumber* OCShareTypeID; //!< NSNumber-packaged OCShareType value

typedef NS_OPTIONS(NSInteger, OCShareTypesMask)
{
	OCShareTypesMaskNone	   = 0,		//!< No shares
	OCShareTypesMaskUserShare  = (1<<0),	//!<
	OCShareTypesMaskGroupShare = (1<<1),
	OCShareTypesMaskLink       = (1<<2),
	OCShareTypesMaskGuest      = (1<<3),
	OCShareTypesMaskRemote     = (1<<4)
};

typedef NS_OPTIONS(NSInteger, OCSharePermissionsMask)
{
	OCSharePermissionsMaskNone    	= 0,
	OCSharePermissionsMaskInternal 	= 0,		// 0
	OCSharePermissionsMaskRead    	= (1<<0),	// 1
	OCSharePermissionsMaskUpdate  	= (1<<1),	// 2
	OCSharePermissionsMaskCreate  	= (1<<2),	// 4
	OCSharePermissionsMaskDelete  	= (1<<3),	// 8
	OCSharePermissionsMaskShare 	= (1<<4)	// 16
};

typedef NS_ENUM(NSUInteger, OCShareScope)
{
	OCShareScopeSharedByUser,		//!< Return shares for items shared by the user
	OCShareScopeSharedWithUser,		//!< Return shares for items shared with the user (does not include cloud shares)
	OCShareScopePendingCloudShares,		//!< Return pending cloud shares
	OCShareScopeAcceptedCloudShares,	//!< Return accepted cloud shares
	OCShareScopeItem,			//!< Return shares for the provided item itself (current user only)
	OCShareScopeItemWithReshares,		//!< Return shares for the provided item itself (all, not just current user)
	OCShareScopeSubItems			//!< Return shares for items contained in the provided (container) item
};

typedef NS_ENUM(NSUInteger, OCShareCategory)
{
	OCShareCategoryUnknown,
	OCShareCategoryWithMe,
	OCShareCategoryByMe
};

typedef NSString* OCShareOptionKey NS_TYPED_ENUM;
typedef NSDictionary<OCShareOptionKey,id>* OCShareOptions;

typedef NSString* OCShareState NS_TYPED_ENUM;

typedef NSString* OCShareID;

typedef NSString* OCShareActionID NS_TYPED_ENUM; //!< ocis graph action ID
typedef NSString* OCShareRoleID NS_TYPED_ENUM; //!< ocis graph role ID

