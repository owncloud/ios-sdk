//
//  OCCore+FileProvider.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 09.06.18.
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

#import "OCCore+FileProvider.h"
#import "OCCore+Internal.h"
#import "OCVault+Internal.h"
#import "NSString+OCPath.h"
#import "OCLogger.h"
#import "OCMacros.h"

@implementation OCCore (FileProvider)

#pragma mark - Fileprovider tools
- (void)retrieveItemFromDatabaseForLocalID:(OCLocalID)localID completionHandler:(void(^)(NSError * __nullable error, OCSyncAnchor __nullable syncAnchor, OCItem * __nullable itemFromDatabase))completionHandler
{
	[self queueBlock:^{
		OCSyncExec(cacheItemRetrieval, {
			OCDatabase *database = self.vault.database;

			if ((database != nil) && database.isOpened)
			{
				[self.vault.database retrieveCacheItemForLocalID:localID completionHandler:^(OCDatabase *db, NSError *error, OCSyncAnchor syncAnchor, OCItem *item) {
					completionHandler(error, syncAnchor, item);

					OCSyncExecDone(cacheItemRetrieval);
				}];
			}
			else
			{
				completionHandler(nil, nil, nil);
				OCSyncExecDone(cacheItemRetrieval);
			}
		});
	}];
}

#pragma mark - Singal changes for items
- (void)signalChangesToFileProviderForItems:(NSArray <OCItem *> *)changedItems
{
	if (self.postFileProviderNotifications)
	{
		[self.vault signalChangesForItems:changedItems];
	}
}

@end
