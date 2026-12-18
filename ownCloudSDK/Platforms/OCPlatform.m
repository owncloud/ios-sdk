//
//  OCPlatform.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 17.01.22.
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

#import "OCPlatform.h"
#import "OCAppIdentity.h"
#import "OCSQLiteDB.h"

@implementation OCPlatform

+ (OCPlatform *)current
{
	static OCPlatform *currentPlatform;

	static dispatch_once_t onceToken;
	dispatch_once(&onceToken, ^{
		currentPlatform = [OCPlatform new];
	});

	return (currentPlatform);
}

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_memoryConfiguration = OCPlatformMemoryConfigurationDefault;

		if ([OCAppIdentity.sharedAppIdentity.componentIdentifier isEqual:OCAppComponentIdentifierFileProviderExtension] ||
		    [OCAppIdentity.sharedAppIdentity.componentIdentifier isEqual:OCAppComponentIdentifierFileProviderUIExtension] ||
		    [OCAppIdentity.sharedAppIdentity.componentIdentifier isEqual:OCAppComponentIdentifierShareExtension] ||
		    [OCAppIdentity.sharedAppIdentity.componentIdentifier isEqual:OCAppComponentIdentifierIntentsExtension])
		{
			_memoryConfiguration = OCPlatformMemoryConfigurationMinimum;
		}
	}

	return (self);
}

@end
