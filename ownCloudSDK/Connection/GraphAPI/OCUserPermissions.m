//
//  OCUserPermissions.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 04.02.25.
//  Copyright © 2025 ownCloud GmbH. All rights reserved.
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

#import "OCUserPermissions.h"

@implementation OCUserPermissions

- (instancetype)initWith:(NSArray<OCUserPermissionIdentifier> *)permissionIDs
{
	if ((self = [super init]) != nil)
	{
		_identifiers = permissionIDs;

		// Extract permissions
		_canCreateSpaces = [_identifiers containsObject:@"Drives.Create.all"];
		_canEditSpaces = [_identifiers containsObject:@"Drives.ReadWrite.all"];
		_canDisableSpaces = [_identifiers containsObject:@"Drives.DeleteProject.all"];
	}

	return (self);
}

@end
