//
//  OCShareRole+GraphAPI.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 29.12.24.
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

#import "OCShareRole+GraphAPI.h"
#import "GASharingLinkType.h"

@implementation OCShareRole (GraphAPI)

+ (NSArray<OCShareRole *> *)linkShareRoles
{
	static NSArray<OCShareRole *> *linkShareRoles;
	static dispatch_once_t onceToken;

	dispatch_once(&onceToken, ^{
		linkShareRoles = @[
			// Roles for links (per https://github.com/owncloud/web/blob/a8bac47148bf8beb1367bfd70a8d37b113be57e2/packages/web-pkg/src/composables/links/useLinkTypes.ts#L45)

			// # LINKS
			// ## Internal
			// - files, folders
			[[OCShareRole alloc]  initWithIdentifier:GASharingLinkTypeInternal
							    type:OCShareRoleTypeInternal
						      shareTypes:OCShareTypesMaskLink
						     permissions:OCSharePermissionsMaskNone
					 customizablePermissions:OCSharePermissionsMaskNone
						       locations:0 // Role is no longer offered, so make it unavailable for choosing (was OCLocationTypeFile|OCLocationTypeFolder)
						      symbolName:@"person.fill"
						   localizedName:OCLocalizedString(@"Invited people", nil)
					    localizedDescription:OCLocalizedString(@"Link works only for invited people. Login is required.", nil)],

			// ## Viewer
			// - files, folders
			[[OCShareRole alloc]  initWithIdentifier:GASharingLinkTypeView
							    type:OCShareRoleTypeViewer
						      shareTypes:OCShareTypesMaskLink
						     permissions:OCSharePermissionsMaskNone
					 customizablePermissions:OCSharePermissionsMaskNone
						       locations:OCLocationTypeFile|OCLocationTypeFolder|OCLocationTypeDrive
						      symbolName:@"eye.fill"
						   localizedName:OCLocalizedString(@"Can view", nil)
					    localizedDescription:OCLocalizedString(@"View, download", nil)],

			// ## Uploader
			// - folders
			[[OCShareRole alloc]  initWithIdentifier:GASharingLinkTypeUpload
							    type:OCShareRoleTypeUploader
						      shareTypes:OCShareTypesMaskLink
						     permissions:OCSharePermissionsMaskNone
					 customizablePermissions:OCSharePermissionsMaskNone
						       locations:0 // Role is no longer offered, so make it unavailable for choosing (was OCLocationTypeFolder)
						      symbolName:@"arrow.up.circle.fill"
						   localizedName:OCLocalizedString(@"Can upload", nil)
					    localizedDescription:OCLocalizedString(@"View, upload, download", nil)],

			// ## Editor
			// - files
			[[OCShareRole alloc]  initWithIdentifier:GASharingLinkTypeEdit
							    type:OCShareRoleTypeEditor
						      shareTypes:OCShareTypesMaskLink
						     permissions:OCSharePermissionsMaskNone
					 customizablePermissions:OCSharePermissionsMaskNone
						       locations:OCLocationTypeFile|OCLocationTypeFolder|OCLocationTypeDrive
						      symbolName:@"pencil"
						   localizedName:OCLocalizedString(@"Can edit", nil)
					    localizedDescription:OCLocalizedString(@"View, upload, edit, download, delete", nil)],

			// - folders
			[[OCShareRole alloc]  initWithIdentifier:GASharingLinkTypeCreateOnly
							    type:OCShareRoleTypeUploader
						      shareTypes:OCShareTypesMaskLink
						     permissions:OCSharePermissionsMaskNone
					 customizablePermissions:OCSharePermissionsMaskNone
						       locations:OCLocationTypeFolder|OCLocationTypeDrive
						      symbolName:@"tray.and.arrow.down.fill"
						   localizedName:OCLocalizedString(@"Secret File Drop", nil)
					    localizedDescription:OCLocalizedString(@"Upload only, existing content is not revealed", nil)]
		];
	});

	return (linkShareRoles);
}

@end
