//
//  OCResourceRequestImage.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 12.01.22.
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

#import "OCResourceRequestImage.h"
#import "OCResourceImage.h"
#import "OCMacros.h"

@implementation OCResourceRequestImage

- (BOOL)satisfiedByResource:(OCResource *)resource
{
	if ([super satisfiedByResource:resource])
	{
		return ([self resourceMeetsSizeRequirement:resource]);
	}

	return (NO);
}

- (BOOL)resourceMeetsSizeRequirement:(OCResource *)resource
{
	OCResourceImage *image;

	if ((image = OCTypedCast(resource, OCResourceImage)) != nil)
	{
		return ((self.maxPixelSize.width <= image.maxPixelSize.width) && (self.maxPixelSize.height <= image.maxPixelSize.height));
	}

	return (NO);
}

@end
