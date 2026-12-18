//
//  OCQuery+OCMocking.m
//  ownCloudMocking
//
//  Created by Javier Gonzalez on 13/11/2018.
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

#import "OCQuery+OCMocking.h"
#import "NSObject+OCSwizzle.h"

@implementation OCQuery (OCMocking)

+ (void)load
{
	[self addMockLocation:OCMockLocationOCQueryRequestChangeSetWithFlags
			  forSelector:@selector(requestChangeSetWithFlags:completionHandler:)
					 with:@selector(ocm_requestChangeSetWithFlags:completionHandler:)];
}

- (void)ocm_requestChangeSetWithFlags:(OCQueryChangeSetRequestFlag)flags completionHandler:(void(^)(OCQueryChangeSetRequestCompletionHandler))completionHandler {

	OCMockOCQueryRequestChangeSetWithFlagsBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationOCQueryRequestChangeSetWithFlags]) != nil)
	{
		mockBlock(flags, completionHandler);
	}
	else
	{
		[self ocm_requestChangeSetWithFlags:flags completionHandler:completionHandler];
	}
}

OCMockLocation OCMockLocationOCQueryRequestChangeSetWithFlags = @"OCQuery.OCQueryRequestChangeSetWithFlags";

@end
