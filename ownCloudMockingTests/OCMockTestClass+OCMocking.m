//
//  OCMockTestClass+OCMocking.m
//  ownCloudMockingTests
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

#import "OCMockTestClass+OCMocking.h"

@implementation OCMockTestClass (OCMocking)

+ (void)load
{
	[self addMockLocation:OCMockLocationMockTestClassReturnsTrue
	      forClassSelector:@selector(returnsTrue)
	      with:@selector(ocm_returnsTrue)];

	[self addMockLocation:OCMockLocationMockTestClassReturnsFalse
	      forSelector:@selector(returnsFalse)
	      with:@selector(ocm_returnsFalse)];
}

+ (BOOL)ocm_returnsTrue
{
	OCMockMockTestClassReturnsTrueBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationMockTestClassReturnsTrue]) != nil)
	{
		return (mockBlock());
	}
	else
	{
		return ([self ocm_returnsTrue]);
	}
}

- (BOOL)ocm_returnsFalse
{
	OCMockMockTestClassReturnsFalseBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationMockTestClassReturnsFalse]) != nil)
	{
		return (mockBlock());
	}
	else
	{
		return ([self ocm_returnsFalse]);
	}
}

@end

OCMockLocation OCMockLocationMockTestClassReturnsTrue = @"OCMockTestClass.returnsTrue";
OCMockLocation OCMockLocationMockTestClassReturnsFalse = @"OCMockTestClass.returnsFalse";

