//
//  OCBackgroundTask.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.04.19.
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

#import "OCBackgroundTask.h"
#import "OCBackgroundManager.h"
#import "OCDeallocAction.h"

@implementation OCBackgroundTask

#pragma mark - Init
+ (instancetype)backgroundTaskWithName:(nullable NSString *)name expirationHandler:(OCBackgroundTaskExpirationHandler)expirationHandler
{
	return ([[self alloc] initWithName:name expirationHandler:expirationHandler]);
}

- (instancetype)initWithName:(nullable NSString *)name expirationHandler:(OCBackgroundTaskExpirationHandler)expirationHandler
{
	if ((self = [super init]) != nil)
	{
		_name = name;
		_expirationHandler = [expirationHandler copy];
	}

	return(self);
}

#pragma mark - Start and end
- (instancetype)start
{
	if ([OCBackgroundManager.sharedBackgroundManager startTask:self])
	{
		return (self);
	}

	return (nil);
}

- (void)end
{
	[OCBackgroundManager.sharedBackgroundManager endTask:self];
}

- (void)endWhenDeallocating:(id)object
{
	__weak OCBackgroundTask *weakSelf = self;

	[OCDeallocAction addAction:^{
		[weakSelf end];
	} forDeallocationOfObject:object];
}

- (void)clearExpirationHandler
{
	_expirationHandler = nil;
}

@end
