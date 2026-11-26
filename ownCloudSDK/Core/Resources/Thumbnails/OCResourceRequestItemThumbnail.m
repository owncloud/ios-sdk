//
//  OCResourceRequestItemThumbnail.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.02.21.
//  Copyright © 2021 ownCloud GmbH. All rights reserved.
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

#import "OCResourceRequestItemThumbnail.h"
#import "OCResource.h"
#import "OCItem+OCThumbnail.h"

@implementation OCResourceRequestItemThumbnail

+ (instancetype)requestThumbnailFor:(OCItem *)item maximumSize:(CGSize)requestedMaximumSizeInPoints scale:(CGFloat)scale waitForConnectivity:(BOOL)waitForConnectivity changeHandler:(OCResourceRequestChangeHandler)changeHandler
{
	OCResourceRequestItemThumbnail *request = [[self alloc] initWithType:OCResourceTypeItemThumbnail identifier:item.fileID];

	if (scale == 0)
	{
		scale = UIScreen.mainScreen.scale;
	}

	request.version = item.eTag;
	request.remoteVersion = item.eTag;
	request.structureDescription = item.thumbnailSpecID;

	request.reference = item;

	request.maxPointSize = requestedMaximumSizeInPoints;
	request.scale = scale;

	request.waitForConnectivity = waitForConnectivity;

	request.changeHandler = changeHandler;

	return (request);
}

- (OCItem *)item
{
	return (self.reference);
}

@end
