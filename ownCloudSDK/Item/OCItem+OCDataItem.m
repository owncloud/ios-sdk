//
//  OCItem+OCDataItem.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.04.22.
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

#import "OCItem+OCDataItem.h"

@implementation OCItem (DataItem)

- (OCDataItemType)dataItemType
{
	return (OCDataItemTypeItem);
}

- (OCDataItemReference)dataItemReference
{
	return (self.localID);
}

- (OCDataItemVersion)dataItemVersion
{
	return (@(_versionSeed ^ ((self.syncActivity << 8) | self.cloudStatus)));
}

#pragma mark - OCDataConverter for OCDrives
+ (void)load
{
	OCDataConverter *itemToPresentableConverter;

	itemToPresentableConverter = [[OCDataConverter alloc] initWithInputType:OCDataItemTypeItem outputType:OCDataItemTypePresentable conversion:^id _Nullable(OCDataConverter * _Nonnull converter, OCItem * _Nullable inItem, OCDataRenderer * _Nullable renderer, NSError * _Nullable __autoreleasing * _Nullable outError, OCDataViewOptions  _Nullable options) {
		OCDataItemPresentable *presentable = nil;
//		__weak OCCore *weakCore = options[OCDataViewOptionCore];

		if (inItem != nil)
		{
			presentable = [[OCDataItemPresentable alloc] initWithItem:inItem];
			presentable.title = inItem.name;
			presentable.subtitle = (inItem.type == OCItemTypeCollection) ? @"folder" : [NSString stringWithFormat:@"file (%ld bytes)", (long)inItem.size];

//			presentable.availableResources = (imageDriveItem != nil) ?
//								((readmeDriveItem != nil) ? 	@[OCDataItemPresentableResourceCoverImage, OCDataItemPresentableResourceCoverDescription] :
//												@[OCDataItemPresentableResourceCoverImage]) :
//								((readmeDriveItem != nil) ? 	@[OCDataItemPresentableResourceCoverDescription] :
//												nil);
//
//			presentable.resourceRequestProvider = ^OCResourceRequest * _Nullable(OCDataItemPresentable * _Nonnull presentable, OCDataItemPresentableResource  _Nonnull presentableResource, OCDataViewOptions  _Nullable options, NSError * _Nullable __autoreleasing * _Nullable outError) {
//				OCResourceRequestDriveItem *resourceRequest = nil;
//
//				if ([presentableResource isEqual:OCDataItemPresentableResourceCoverImage] && (imageDriveItem != nil))
//				{
//					resourceRequest = [OCResourceRequestDriveItem requestDriveItem:imageDriveItem waitForConnectivity:YES changeHandler:nil];
//				}
//
//				if ([presentableResource isEqual:OCDataItemPresentableResourceCoverDescription] && (readmeDriveItem != nil))
//				{
//					resourceRequest = [OCResourceRequestDriveItem requestDriveItem:readmeDriveItem waitForConnectivity:YES changeHandler:nil];
//				}
//
//				resourceRequest.lifetime = OCResourceRequestLifetimeSingleRun;
//				resourceRequest.core = weakCore;
//
//				return (resourceRequest);
//			};
		}

		return (presentable);
	}];

	[OCDataRenderer.defaultRenderer addConverters:@[
		itemToPresentableConverter
	]];
}

@end
