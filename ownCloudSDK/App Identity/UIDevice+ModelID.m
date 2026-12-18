//
//  UIDevice+ModelID.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 11.11.19.
//  Copyright © 2019 ownCloud GmbH. All rights reserved.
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

#import "UIDevice+ModelID.h"
#include <sys/sysctl.h>

@implementation UIDevice (ModelID)

- (NSString *)ocModelIdentifier
{
	static NSString *modelIdentifier;

	if (modelIdentifier == nil)
	{
		size_t size = 0;

		sysctlbyname("hw.machine", NULL, &size, NULL, 0);

		modelIdentifier = @"Unknown";

		if (size > 0)
		{
			void *hwModel;

			if ((hwModel = calloc(1, size+1)) != NULL)
			{
				sysctlbyname("hw.machine", hwModel, &size, NULL, 0);

				modelIdentifier = [[NSString alloc] initWithUTF8String:hwModel];

				free(hwModel);
			}
		}
	}

	return (modelIdentifier);
}

@end
