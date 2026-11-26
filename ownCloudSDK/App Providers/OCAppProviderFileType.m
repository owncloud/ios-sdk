//
//  OCAppProviderFileType.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 05.09.22.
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

#import "OCAppProviderFileType.h"
#import "OCMacros.h"
#import "OCResourceRequestURLItem.h"

@interface OCAppProviderFileType ()
{
	OCResourceRequest *_iconResourceRequest;
}
@end

@implementation OCAppProviderFileType

- (OCResourceRequest *)iconResourceRequest
{
	if ((_iconResourceRequest == nil) && (_iconURL != nil))
	{
		_iconResourceRequest = [OCResourceRequestURLItem requestURLItem:_iconURL identifier:nil version:OCResourceRequestURLItem.weekSpecificVersion structureDescription:@"icon" waitForConnectivity:YES changeHandler:nil];
		_iconResourceRequest.retryIfNotFound = NO;
	}

	return (_iconResourceRequest);
}

- (UIImage *)icon
{
	return (OCTypedCast(self.iconResourceRequest.resource, OCResourceImage).image.image);
}

#pragma mark - Description
- (NSString *)description
{
	return ([NSString stringWithFormat:@"<%@: %p%@%@%@%@%@%@, allowCreation: %d>", NSStringFromClass(self.class), self,
		OCExpandVar(mimeType),
		OCExpandVar(extension),
		OCExpandVar(name),
		OCExpandVar(iconURL),
		OCExpandVar(typeDescription),
		OCExpandVar(defaultAppName),
		_allowCreation
	]);
}

@end
