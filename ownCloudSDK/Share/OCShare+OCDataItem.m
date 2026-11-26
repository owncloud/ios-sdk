//
//  OCShare+OCDataItem.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 19.12.22.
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

#import "OCShare+OCDataItem.h"
#import "OCDataRenderer.h"
#import "OCDataConverter.h"
#import "OCDataItemPresentable.h"
#import "OCSharePermission.h"

@implementation OCShare (OCDataItem)

- (OCDataItemType)dataItemType
{
	return (OCDataItemTypeShare);
}

- (OCDataItemReference)dataItemReference
{
	return (self.identifier);
}

- (OCDataItemVersion)dataItemVersion
{
	NSArray<OCShare *> *otherItemShares = self.otherItemShares;
	NSString *otherItemSharesVersions = @"";

	if ((otherItemShares != nil) && (otherItemShares.count > 0))
	{
		for (OCShare *share in otherItemShares)
		{
			otherItemSharesVersions = [otherItemSharesVersions stringByAppendingString:(NSString *)share.dataItemVersion];
		}
	}

	return ([NSString stringWithFormat:@"%@%lx%@%@%@%d%@_%@%@%@%@", self.itemLocation.string, self.permissions, self.name, self.token, self.url, self.protectedByPassword, self.state, self.accepted, self.expirationDate, otherItemSharesVersions, self.firstRoleID]);
}

#pragma mark - OCDataConverter for OCDrives
+ (void)load
{
	OCDataConverter *shareToPresentableConverter;

	shareToPresentableConverter = [[OCDataConverter alloc] initWithInputType:OCDataItemTypeShare outputType:OCDataItemTypePresentable conversion:^id _Nullable(OCDataConverter * _Nonnull converter, OCShare * _Nullable inShare, OCDataRenderer * _Nullable renderer, NSError * _Nullable __autoreleasing * _Nullable outError, OCDataViewOptions  _Nullable options) {
		OCDataItemPresentable *presentable = nil;

		if (inShare != nil)
		{
			presentable = [[OCDataItemPresentable alloc] initWithItem:inShare];
			presentable.title = inShare.itemLocation.path;
			presentable.subtitle = inShare.owner.displayName;
		}

		return (presentable);
	}];

	[OCDataRenderer.defaultRenderer addConverters:@[
		shareToPresentableConverter
	]];
}

@end
