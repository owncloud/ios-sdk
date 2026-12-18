//
//  NSObject+OCMockManager.m
//  ownCloudMocking
//
//  Created by Felix Schwarz on 11.07.18.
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

#import "NSObject+OCMockManager.h"
#import "NSObject+OCSwizzle.h"

@implementation NSObject (OCMockManager)

+ (void)addMockLocation:(OCMockLocation)mockLocation forSelector:(SEL)originalSelector with:(SEL)mockingSelector
{
	// OCLogDebug(@"Added mocking location %@", mockLocation);

	[self exchangeInstanceMethodImplementationOfClass:self selector:originalSelector withSelector:mockingSelector ofClass:self];
}

+ (void)addMockLocation:(OCMockLocation)mockLocation forClassSelector:(SEL)originalSelector with:(SEL)mockingSelector;
{
	// OCLogDebug(@"Added mocking location %@", mockLocation);

	[self exchangeClassMethodImplementationOfClass:self selector:originalSelector withSelector:mockingSelector ofClass:self];
}

@end
