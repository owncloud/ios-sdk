//
//  OCVaultLocation.m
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

#import "OCVaultLocation.h"
#import "OCVFSCore.h"
#import "OCMacros.h"

@implementation OCVaultLocation

#pragma mark - VFS item ID
- (instancetype)initWithVFSItemID:(OCVFSItemID)vfsItemID
{
	if ((self = [super init]) != nil)
	{
		BOOL recognized = NO;

		NSArray<NSString *> *segments = [vfsItemID componentsSeparatedByString:@"\\"];

		if (segments.count > 0)
		{
			if ([segments[0] isEqual:@"V"])
			{
				// Virtual items: V\[bookmarkUUID]\[driveID] or V\[vfsNodeID]
				if (segments.count > 1)
				{
					if (segments.count > 2)
					{
						OCBookmarkUUIDString uuidString = segments[1];
						self.bookmarkUUID = [[NSUUID alloc] initWithUUIDString:uuidString];
						self.driveID = segments[2];
						self.isVirtual = YES;
						recognized = YES;
					}
					else
					{
						self.vfsNodeID = segments[1];
						self.isVirtual = YES;
						recognized = YES;
					}
				}
			}

			if ([segments[0] isEqual:@"I"])
			{
				// Real items: 	 I\[bookmarkUUID]\[driveID]\[localID][\[fileName]]
				if (segments.count > 3)
				{
					OCBookmarkUUIDString uuidString = segments[1];
					self.bookmarkUUID = [[NSUUID alloc] initWithUUIDString:uuidString];
					self.driveID = segments[2];
					self.localID = segments[3];
					recognized = YES;
				}
				else if (segments.count > 2)
				{
					OCBookmarkUUIDString uuidString = segments[1];
					self.bookmarkUUID = [[NSUUID alloc] initWithUUIDString:uuidString];
					self.localID = segments[2];
					recognized = YES;
				}
			}
		}

		if (!recognized)
		{
			return (nil);
		}
	}

	return (self);
}

- (OCVFSItemID)vfsItemID
{
	if ((_bookmarkUUID != nil) && (_driveID != nil) && _isVirtual)
	{
		return ([[NSString alloc] initWithFormat:@"V\\%@\\%@", _bookmarkUUID, _driveID]);
	}
	else if (_vfsNodeID != nil)
	{
		return ([[NSString alloc] initWithFormat:@"V\\%@", _vfsNodeID]);
	}
	else if ((_bookmarkUUID != nil) && (_localID != nil))
	{
		return ([OCVFSCore composeVFSItemIDForOCItemWithBookmarkUUID:_bookmarkUUID.UUIDString driveID:_driveID localID:_localID]);
	}

	return (nil);
}

#pragma mark - Description
- (NSString *)description
{
	return ([NSString stringWithFormat:@"<%@: %p, isVirtual: %d%@%@%@%@>", NSStringFromClass(self.class), self,
		_isVirtual,
		OCExpandVar(bookmarkUUID),
		OCExpandVar(driveID),
		OCExpandVar(localID),
		OCExpandVar(vfsNodeID)
	]);
}

@end
