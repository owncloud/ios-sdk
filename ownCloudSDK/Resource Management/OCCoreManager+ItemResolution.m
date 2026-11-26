//
//  OCCoreManager+ItemResolution.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.02.21.
//  Copyright © 2021 ownCloud GmbH. All rights reserved.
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

#import "OCCoreManager+ItemResolution.h"
#import "NSError+OCError.h"

@implementation OCCoreManager (ItemResolution)

- (void)requestCoreForBookmarkWithItemWithLocalID:(OCLocalID)localID setup:(void(^)(OCCore * _Nullable core, NSError * _Nullable error))setupHandler completionHandler:(void(^)(NSError * _Nullable error, OCCore * _Nullable core, OCItem * _Nullable item))completionHandler
{
	// Locate the bookmark whose database contains the provided localID
	[OCBookmarkManager.sharedBookmarkManager locateBookmarkForItemWithLocalID:localID completionHandler:^(NSError * _Nullable error, OCBookmark * _Nullable bookmark, OCItem * _Nullable item) {
		if ((bookmark != nil) && (item != nil))
		{
			// Request a core for the bookamrk
			[self requestCoreForBookmark:bookmark setup:setupHandler completionHandler:^(OCCore * _Nullable core, NSError * _Nullable error) {
				if (core != nil)
				{
					// Make sure the item is "fresh"
					[core.vault.database retrieveCacheItemForLocalID:localID completionHandler:^(OCDatabase *db, NSError *error, OCSyncAnchor syncAnchor, OCItem *item) {
						if (item != nil)
						{
							// Provide core and item
							completionHandler(nil, core, item);
						}
						else
						{
							// Return core and itemNotFound error
							[self returnCoreForBookmark:bookmark completionHandler:^{
								completionHandler(OCError(OCErrorItemNotFound), nil, nil);
							}];
						}
					}];
				}
				else
				{
					completionHandler(error, nil, nil);
				}
			}];
		}
		else
		{
			completionHandler(error, nil, nil);
		}
	}];
}

@end
