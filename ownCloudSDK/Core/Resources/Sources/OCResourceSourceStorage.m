//
//  OCResourceSourceStorage.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 03.01.22.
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

#import "OCResourceSourceStorage.h"
#import "OCResourceManager.h"
#import "OCMacros.h"
#import "OCItem.h"

@implementation OCResourceSourceStorage

- (OCResourceType)type
{
	return (OCResourceTypeAny);
}

- (OCResourceSourceIdentifier)identifier
{
	return (OCResourceSourceIdentifierStorage);
}

- (OCResourceSourcePriority)priorityForType:(OCResourceType)type
{
	return (OCResourceSourcePriorityLocalCache);
}

- (OCResourceQuality)qualityForRequest:(OCResourceRequest *)request
{
	if ([request.type isEqual:OCResourceTypeItemThumbnail])
	{
		if ((request.maxPixelSize.width > 0) && (request.maxPixelSize.height > 0))
		{
			OCItem *item;

			if ((item = OCTypedCast(request.reference, OCItem)) != nil)
			{
				if (item.type == OCItemTypeFile)
				{
					return (OCResourceQualityCached);
				}
			}
		}

		return (OCResourceQualityNone);
	}

	if ([request.type isEqual:OCResourceTypeAvatar])
	{
		if ((request.maxPixelSize.width > 0) && (request.maxPixelSize.height > 0))
		{
			if (OCTypedCast(request.reference, OCUser) != nil)
			{
				return (OCResourceQualityCached);
			}
		}

		return (OCResourceQualityNone);
	}

	return (OCResourceQualityCached);
}

- (void)provideResourceForRequest:(OCResourceRequest *)request resultHandler:(OCResourceSourceResultHandler)resultHandler
{
	[self.manager retrieveResourceForRequest:request completionHandler:^(NSError * _Nullable error, OCResource * _Nullable resource) {
		resource.originSourceIdentifier = OCResourceSourceIdentifierStorage;

		resultHandler(error, resource);
	}];
}

@end

OCResourceSourceIdentifier OCResourceSourceIdentifierStorage = @"vault.storage";
