//
//  OCCoreManager+OCMocking.m
//  ownCloudMocking
//
//  Created by Javier Gonzalez on 09/11/2018.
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

#import "OCCoreManager+OCMocking.h"
#import "NSObject+OCSwizzle.h"

@implementation OCCoreManager (OCMocking)

+ (void)load
{
	[self addMockLocation:OCMockLocationOCCoreManagerRequestCoreForBookmark
			  forSelector:@selector(requestCoreForBookmark:setup:completionHandler:)
					 with:@selector(ocm_requestCoreForBookmark:setup:completionHandler:)];
}

- (void)ocm_requestCoreForBookmark:(OCBookmark *)bookmark setup:(void(^)(OCCore *core, NSError *))setupHandler completionHandler:(void (^)(OCCore *core, NSError *error))completionHandler {

	OCMockOCCoreManagerRequestCoreForBookmarkBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationOCCoreManagerRequestCoreForBookmark]) != nil)
	{
		return(mockBlock(bookmark, setupHandler, completionHandler));
	}
	else
	{
		return([self ocm_requestCoreForBookmark:bookmark setup:setupHandler completionHandler:completionHandler]);
	}
}

OCMockLocation OCMockLocationOCCoreManagerRequestCoreForBookmark = @"OCCoreManager.requestCoreForBookmark";

@end
