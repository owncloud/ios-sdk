//
//  OCResourceRequestAvatar.m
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

#import "OCResourceRequestAvatar.h"
#import "OCResource.h"

@implementation OCResourceRequestAvatar

+ (instancetype)requestAvatarFor:(OCUser *)user maximumSize:(CGSize)requestedMaximumSizeInPoints scale:(CGFloat)scale waitForConnectivity:(BOOL)waitForConnectivity changeHandler:(OCResourceRequestChangeHandler)changeHandler
{
	OCResourceRequestAvatar *request;

	if (scale == 0)
	{
		scale = UIScreen.mainScreen.scale;
	}

	request = [[OCResourceRequestAvatar alloc] initWithType:OCResourceTypeAvatar identifier:user.uniqueIdentifier];
	request.reference = user;

	request.maxPointSize = requestedMaximumSizeInPoints;
	request.scale = scale;

	request.waitForConnectivity = waitForConnectivity;
	request.changeHandler = changeHandler;

	return (request);
}

@end
