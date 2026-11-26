//
//  OCShare+GraphAPI.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 18.12.24.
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

#import "OCShare+GraphAPI.h"
#import "OCShareRole+GraphAPI.h"
#import "OCIdentity+GraphAPI.h"
#import "OCSharePermission.h"
#import "GASharingLink.h"

@implementation OCShare (GraphAPI)

+ (nonnull instancetype)shareFromGAPermission:(nonnull GAPermission *)gaPermission roleDefinitions:(NSArray<GAUnifiedRoleDefinition *> *)gaRoleDefinitions forLocation:(nonnull OCLocation *)location item:(nullable OCItem *)item category:(OCShareCategory)category
{
	OCShare *share = [OCShare new];

	share.category = (category != OCShareCategoryUnknown) ? category : ((gaPermission.invitation != nil) ? OCShareCategoryWithMe : OCShareCategoryByMe);

	share.identifier = gaPermission.identifier;
	share.itemLocation = (location != nil) ? location : item.location;
	share.itemType = share.itemLocation.type;
	share.itemFileID = (share.itemType == OCLocationTypeDrive) ? nil : ((location.fileID != nil) ? location.fileID : item.fileID);
	share.itemMIMEType = (share.itemType == OCLocationTypeDrive) ? nil : item.mimeType;

	share.recipient = [OCIdentity identityFromGASharePointIdentitySet:gaPermission.grantedToV2];
	share.sharePermissions = [gaPermission sharePermissionsUsingRoleDefinitions:gaRoleDefinitions];

	if (gaPermission.link != nil)
	{
		share.url = gaPermission.link.webUrl;
		share.name = gaPermission.link.libreGraphDisplayName;
		share.type = OCShareTypeLink;
		if (gaPermission.link.type != nil)
		{
			// Find role among ocis link share roles
			for (OCShareRole *linkRole in OCShareRole.linkShareRoles)
			{
				if ([linkRole.identifier isEqual:gaPermission.link.type])
				{
					share.sharePermissions = @[ [[OCSharePermission alloc] initWithRole:linkRole] ];
					break;
				}
			}

			if (share.sharePermissions.count == 0)
			{
				// Fallback in case none of the standard link share roles fits
				share.sharePermissions = @[ [[OCSharePermission alloc] initWithRoleID:gaPermission.link.type] ];
			}
		}
	}

	share.creationDate = gaPermission.createdDateTime;
	share.expirationDate = gaPermission.expirationDateTime;

	share.protectedByPassword = gaPermission.hasPassword.boolValue;

	share->_originGAPermission = gaPermission;

	if (share.recipient != nil) {
		switch (share.recipient.type) {
			case OCIdentityTypeUser:
				share.type = OCShareTypeUserShare;
			break;

			case OCIdentityTypeGroup:
				share.type = OCShareTypeGroupShare;
			break;
		}
	}

	return (share);
}

@end
