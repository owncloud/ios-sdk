//
//  OCShareRole.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 13.10.22.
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

#import "OCShareRole.h"
#import "OCMacros.h"

@implementation OCShareRole

- (instancetype)initWithIdentifier:(OCShareRoleID)identifier type:(OCShareRoleType)type shareTypes:(OCShareTypesMask)shareTypes permissions:(OCSharePermissionsMask)permissions customizablePermissions:(OCSharePermissionsMask)customizablePermissions locations:(OCLocationType)locations symbolName:(OCSymbolName)symbolName localizedName:(NSString *)localizedName localizedDescription:(NSString *)localizedDescription
{
	if ((self = [super init]) != nil)
	{
		_identifier = identifier;

		_type = type;
		_shareTypes = shareTypes;

		_permissions = permissions;
		_customizablePermissions = customizablePermissions;

		_locations = locations;

		_symbolName = symbolName;
		_localizedName = localizedName;
		_localizedDescription = localizedDescription;
	}

	return (self);
}

- (OCSymbolName)symbolName
{
	if ((_symbolName == nil) && (_identifier != nil)) {
		NSDictionary<OCShareRoleID, OCSymbolName> *roleIDToSymbolMap = @{
			// Based on https://github.com/owncloud/web/blob/master/packages/web-runtime/themes/owncloud/theme.json
			@"b1e2218d-eef8-4d4c-b82d-0f1a1b48f3b5" : @"eye.fill", 			// UnifiedRoleViewer
			@"a8d5fe5e-96e3-418d-825b-534dbdf22b99" : @"eye.fill",			// UnifiedRoleSpaceViewer
			@"2d00ce52-1fc2-4dbc-8b95-a73b73395f5a" : @"pencil",			// UnifiedRoleFileEditor
			@"fb6c3e19-e378-47e5-b277-9732f9de6e21" : @"pencil",			// UnifiedRoleEditor
			@"58c63c02-1d89-4572-916a-870abc5a1b7d" : @"pencil",			// UnifiedRoleSpaceEditor
			@"312c0871-5ef7-4b3a-85b6-0e4074c64049" : @"person.fill", 		// UnifiedRoleManager
			@"1c996275-f1c9-4e71-abdf-a42f6495e960" : @"arrow.up.circle.fill",	// UnifiedRoleUploader
			@"aa97fe03-7980-45ac-9e50-b325749fd7e6" : @"shield",			// UnifiedRoleSecureView

			// ByCS roles, based on https://0276.drive.bycs.de/themes/bycs/theme.json
			@"e8ea8b21-abd4-45d2-b893-8d1546378e9e" : @"pencil", 			// UnifiedRoleEditorListGrants / "Kann bearbeiten ohne Historie" (can edit without history)
			@"0911d62b-1e3f-4778-8b1b-903b7e4e8476" : @"pencil", 			// UnifiedRoleEditorListGrantsWithVersions / "Kann bearbeiten" (can edit)
			@"3284f2d5-0070-4ad8-ac40-c247f7c1fb27" : @"pencil",			// UnifiedRoleSpaceEditorWithoutVersions
			@"b173329d-cf2e-42f0-a595-ee410645d840" : @"pencil",			// UnifiedRoleFileEditorListGrantsWithVersions
			@"c1235aea-d106-42db-8458-7d5610fb0a67" : @"pencil",			// UnifiedRoleFileEditorListGrants
			@"d5041006-ebb3-4b4a-b6a4-7c180ecfb17d" : @"eye.fill"			// UnifiedRoleViewerListGrants
		};

		return roleIDToSymbolMap[_identifier];
	}

	return (_symbolName);
}

- (BOOL)isEqual:(id)object
{
	OCShareRole *otherRole;

	if ((otherRole = OCTypedCast(object, OCShareRole)) == nil)
	{
		return (NO);
	}

	if (OCNANotEqual(_identifier, otherRole.identifier) ||
	    OCNANotEqual(_type, otherRole.type) ||
	    (_shareTypes != otherRole.shareTypes) ||
	    (_permissions != otherRole.permissions) ||
	    (_customizablePermissions != otherRole.customizablePermissions) ||
	    (_locations != otherRole.locations))
	{
		return (NO);
	}

	return (YES);
}

- (NSUInteger)hash
{
	return (_identifier.hash ^ _type.hash ^ ((NSUInteger)_shareTypes << 8) ^ ((NSUInteger)_permissions << 16) ^ ((NSUInteger)_customizablePermissions << 24) ^ ((NSUInteger)_locations << 32) ^ _symbolName.hash ^ _localizedName.hash ^ _localizedDescription.hash);
}

+ (BOOL)isRoleID:(OCShareRoleID)identifier equalTo:(OCShareRoleID)otherIdentifier
{
	if ([identifier isEqual:otherIdentifier])
	{
		return(YES);
	}

	if (([identifier      isEqualToString:OCShareRoleIDManager] || [identifier      isEqualToString:OCShareRoleIDManagerV1]) &&
	    ([otherIdentifier isEqualToString:OCShareRoleIDManager] || [otherIdentifier isEqualToString:OCShareRoleIDManagerV1]))
	{
		return (YES);
	}

	if (([identifier      isEqualToString:OCShareRoleIDEditor] || [identifier      isEqualToString:OCShareRoleIDEditorV1]) &&
	    ([otherIdentifier isEqualToString:OCShareRoleIDEditor] || [otherIdentifier isEqualToString:OCShareRoleIDEditorV1]))
	{
		return (YES);
	}

	if (([identifier      isEqualToString:OCShareRoleIDViewer] || [identifier      isEqualToString:OCShareRoleIDViewerV1]) &&
	    ([otherIdentifier isEqualToString:OCShareRoleIDViewer] || [otherIdentifier isEqualToString:OCShareRoleIDViewerV1]))
	{
		return (YES);
	}

	return (NO);
}

@end

OCShareRoleType OCShareRoleTypeInternal = @"internal";
OCShareRoleType OCShareRoleTypeViewer = @"viewer";
OCShareRoleType OCShareRoleTypeUploader = @"uploader";
OCShareRoleType OCShareRoleTypeEditor = @"editor";
OCShareRoleType OCShareRoleTypeContributor = @"contributor";
OCShareRoleType OCShareRoleTypeManager = @"manager";
OCShareRoleType OCShareRoleTypeCustom = @"custom";

// as per https://github.com/owncloud/web/blob/6983ef727ea25430d57c7625ec53f0b249132246/packages/web-client/src/graph/drives/drives.ts#L9
OCShareRoleID OCShareRoleIDManagerV1 = @"manager"; // v1 role id
OCShareRoleID OCShareRoleIDViewerV1 = @"viewer"; // v1 role id
OCShareRoleID OCShareRoleIDEditorV1 = @"editor"; // v1 role id

OCShareRoleID OCShareRoleIDManager = @"312c0871-5ef7-4b3a-85b6-0e4074c64049"; // v2 role id
OCShareRoleID OCShareRoleIDViewer = @"a8d5fe5e-96e3-418d-825b-534dbdf22b99"; // v2 role id
OCShareRoleID OCShareRoleIDEditor = @"58c63c02-1d89-4572-916a-870abc5a1b7d"; // v2 role id
