//
//  OCAuthenticationMethod+UIAppExtension.m
//  ownCloudUI
//
//  Created by Felix Schwarz on 08.06.18.
//  Copyright © 2018 ownCloud GmbH. All rights reserved.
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

#import "OCAuthenticationMethod+UIAppExtension.h"

@protocol OCUIApplicationProtocol

+ (id<OCUIApplicationProtocol>)sharedApplication;
- (UIApplicationState)applicationState;

@end

@implementation OCAuthenticationMethod (UIAppExtension)

- (BOOL)cacheSecrets
{
	// Only cache secret if the app is running in the foreground and receiving events
	Class uiApplicationClass;

	if ((uiApplicationClass = NSClassFromString(@"UIApplication")) != nil)
	{
		return ([uiApplicationClass sharedApplication].applicationState == UIApplicationStateActive);
	}

	return (NO);
}

@end
