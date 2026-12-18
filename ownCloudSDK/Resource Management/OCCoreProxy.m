//
//  OCCoreProxy.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 16.09.19.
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

#import "OCCoreProxy.h"
#import "OCLogger.h"
#import <objc/runtime.h>

@implementation OCCoreProxy

- (instancetype)initWithCore:(OCCore *)core
{
	_core = core;
	_bookmarkUUID = core.bookmark.uuid;

	return (self);
}

- (NSMethodSignature *)methodSignatureForSelector:(SEL)selector
{
	if (_core == nil)
	{
		NSArray<OCLogTagName> *tags = @[ @"ZOMBIE" ];
		OCRLogError(tags, @"Zombie core %@: call to %s via %@", _bookmarkUUID, sel_getName(selector), [NSThread callStackSymbols]);
	}
	return ([_core methodSignatureForSelector:selector]);
}

- (void)forwardInvocation:(NSInvocation *)invocation
{
	if (_core == nil)
	{
		NSArray<OCLogTagName> *tags = @[ @"ZOMBIE" ];
		OCRLogError(tags, @"Zombie core %@: invocation %@ via %@", _bookmarkUUID, invocation, [NSThread callStackSymbols]);
		return;
	}

	[invocation setTarget:_core];
	[invocation invoke];
}

+ (BOOL)conformsToProtocol:(Protocol *)protocol
{
	return ([[OCCore class] conformsToProtocol:protocol]);
}

- (BOOL)conformsToProtocol:(Protocol *)protocol
{
	if (_core == nil)
	{
		NSArray<OCLogTagName> *tags = @[ @"ZOMBIE" ];
		OCRLogError(tags, @"Zombie core %@: protocol conformance check for %@ via %@", _bookmarkUUID, protocol, [NSThread callStackSymbols]);
		return(NO);
	}

	return ([_core conformsToProtocol:protocol]);
}

@end
