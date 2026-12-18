//
//  OCBookmark+DataItem.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.11.22.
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

#import "OCBookmark+DataItem.h"
#import "OCDataTypes.h"
#import "OCResource.h"
#import "OCMacros.h"
#import "OCPlatform.h"

@implementation OCBookmark (DataItem)

- (OCDataItemType)dataItemType
{
	return (OCDataItemTypeBookmark);
}

- (OCDataItemReference)dataItemReference
{
	return (self.uuid.UUIDString);
}

- (OCDataItemVersion)dataItemVersion
{
	if (OCPlatform.current.memoryConfiguration != OCPlatformMemoryConfigurationMinimum)
	{
		OCResource *avatarResource = OCTypedCast(self.avatar, OCResource);
		NSString *avatarVersion = ((avatarResource != nil) ? avatarResource.version : @"");

		return ([NSString stringWithFormat:@"%@%@%@%@%@%@%@", self.name, self.url, self.originURL, self.userName, self.userDisplayName, self.authenticationDataID, avatarVersion]);
	}
	else
	{
		return ([NSString stringWithFormat:@"%@%@%@%@%@%@", self.name, self.url, self.originURL, self.userName, self.userDisplayName, self.authenticationDataID]);
	}
}

@end
