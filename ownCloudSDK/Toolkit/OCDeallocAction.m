//
//  OCDeallocAction.m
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

#import "OCDeallocAction.h"
#import <objc/runtime.h>

@interface OCDeallocAction ()
{
	dispatch_block_t _action;
}

@end

@implementation OCDeallocAction

+ (void)addAction:(dispatch_block_t)action forDeallocationOfObject:(id)object;
{
	OCDeallocAction *deallocAction = [[OCDeallocAction alloc] initWithAction:action];

	objc_setAssociatedObject(object, (__bridge const void *)deallocAction, deallocAction, OBJC_ASSOCIATION_RETAIN);
}

- (instancetype)initWithAction:(dispatch_block_t)action
{
	if ((self = [super init]) != nil)
	{
		_action = [action copy];
	}

	return (self);
}

- (void)dealloc
{
	if (_action != nil)
	{
		_action();
		_action = nil;
	}
}

@end
