//
//  GAPermission+SharePermission.m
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

#import "GAPermission+SharePermission.h"
#import "GAUnifiedRoleDefinition.h"

@implementation GAPermission (SharePermission)

- (nullable NSArray<OCSharePermission *> *)sharePermissionsUsingRoleDefinitions:(nullable NSArray<GAUnifiedRoleDefinition *> *)roleDefinitions
{
	NSMutableArray<OCSharePermission *> *permissions = [NSMutableArray new];

	if (self.roles.count > 0) {
		for (OCShareRoleID roleID in self.roles) {
			OCShareRole *role = nil;
			for (GAUnifiedRoleDefinition *roleDefinition in roleDefinitions) {
				if ([roleDefinition.identifier isEqual:roleID]) {
					role = roleDefinition.role;
				}
			}

			if (role != nil)
			{
				[permissions addObject:[[OCSharePermission alloc] initWithRole:role]];
			}
			else
			{
				[permissions addObject:[[OCSharePermission alloc] initWithRoleID:roleID]];
			}
		}
	}

	if (self.libreGraphPermissionsActions.count > 0) {
		[permissions addObject:[[OCSharePermission alloc] initWithActions:self.libreGraphPermissionsActions]];
	}

	return (permissions);
}

@end
