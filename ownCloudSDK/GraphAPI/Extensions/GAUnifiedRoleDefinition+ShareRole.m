//
//  GAUnifiedRoleDefinition+ShareRole.m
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

#import "GAUnifiedRoleDefinition+ShareRole.h"
#import "GAUnifiedRolePermission.h"
#import "OCShareRole.h"

@implementation GAUnifiedRoleDefinition (ShareRole)

- (OCShareRole *)role
{
	if (_role == nil) {
		OCShareRole *role = [OCShareRole new];

		role.identifier = self.identifier;

		role.localizedName = self.displayName;
		role.localizedDescription = self.desc;

		role.weight = self.libreGraphWeight;

		role.locations = OCLocationTypeUnknown;

		NSMutableSet<OCShareActionID> *allowedActions = nil;

		for (GAUnifiedRolePermission *rolePermission in self.rolePermissions)
		{
			if ([rolePermission.condition isEqual:@"exists @Resource.Root"]) {
				role.locations |= OCLocationTypeDrive;
			}

			if ([rolePermission.condition isEqual:@"exists @Resource.Folder"]) {
				role.locations |= OCLocationTypeFolder;
			}

			if ([rolePermission.condition isEqual:@"exists @Resource.File"]) {
				role.locations |= OCLocationTypeFile;
			}

			if (rolePermission.allowedResourceActions != nil) {
				if (allowedActions == nil) { allowedActions = [NSMutableSet new]; }
				[allowedActions addObjectsFromArray:rolePermission.allowedResourceActions];
			}
		}

		role.allowedActions = (allowedActions.count > 0) ? allowedActions.allObjects : nil;

		_role = role;
	}
	return (_role);
}

@end
