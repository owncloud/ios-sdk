//
//  OCResourceSourceDriveItems.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 12.04.22.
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

#import "OCResourceSourceDriveItems.h"
#import "OCMacros.h"
#import "OCResource.h"
#import "OCResourceTypes.h"
#import "OCResourceImage.h"
#import "OCResourceText.h"
#import "OCResourceRequestDriveItem.h"
#import "OCCore.h"
#import "NSError+OCError.h"

@implementation OCResourceSourceDriveItems

- (OCResourceType)type
{
	return (OCResourceTypeDriveItem);
}

- (OCResourceSourceIdentifier)identifier
{
	return (OCResourceSourceIdentifierDriveItem);
}

- (OCResourceQuality)qualityForRequest:(OCResourceRequest *)request
{
	if ([request isKindOfClass:OCResourceRequestDriveItem.class] && [request.reference isKindOfClass:GADriveItem.class])
	{
		if (OCTypedCast(request.reference, GADriveItem) != nil)
		{
			return (OCResourceQualityNormal);
		}
	}

	return (OCResourceQualityNone);
}

- (void)provideResourceForRequest:(OCResourceRequest *)request resultHandler:(OCResourceSourceResultHandler)resultHandler
{
	OCResourceRequestDriveItem *driveItemRequest;
	GADriveItem *driveItem;
	NSURL *url;

	if (((driveItemRequest = OCTypedCast(request, OCResourceRequestDriveItem)) != nil) &&
	    ((driveItem = OCTypedCast(driveItemRequest.reference, GADriveItem)) != nil) &&
	    ((url = driveItem.webDavUrl) != nil))
	{
		[super provideResourceForRequest:driveItemRequest url:url eTag:nil customizeRequest:nil resultHandler:resultHandler];
		return;
	}

	resultHandler(OCError(OCErrorInsufficientParameters), nil);
}

@end

OCResourceSourceIdentifier OCResourceSourceIdentifierDriveItem = @"core.driveItem";
