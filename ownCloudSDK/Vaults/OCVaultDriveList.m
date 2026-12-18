//
//  OCVaultDriveList.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 16.05.22.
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

#import "OCVaultDriveList.h"
#import "OCEvent.h"

@implementation OCVaultDriveList

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_subscribedDriveIDs = [NSMutableSet new];
		_drives = @[ ];
	}

	return (self);
}

+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (nullable instancetype)initWithCoder:(nonnull NSCoder *)decoder
{
	if ((self = [super init]) != nil)
	{
		_drives = [decoder decodeObjectOfClasses:OCEvent.safeClasses forKey:@"drives"];
		_subscribedDriveIDs = [decoder decodeObjectOfClasses:OCEvent.safeClasses forKey:@"subscribedDriveIDs"];

		_detachedDrives = [decoder decodeObjectOfClasses:OCEvent.safeClasses forKey:@"detachedDrives"];
	}

	return (self);
}

- (void)encodeWithCoder:(nonnull NSCoder *)coder
{
	[coder encodeObject:_drives forKey:@"drives"];
	[coder encodeObject:_subscribedDriveIDs forKey:@"subscribedDriveIDs"];

	[coder encodeObject:_detachedDrives forKey:@"detachedDrives"];
}

@end
