//
//  OCBookmark+DBMigration.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 22.03.21.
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

#import "OCBookmark+DBMigration.h"
#import "OCCoreManager.h"
#import "OCDatabase.h"
#import "OCVault.h"

@implementation OCBookmark (DBMigration)

@dynamic needsDatabaseUpgrade;

- (BOOL)needsDatabaseUpgrade
{
	return (
		// No database version => database older than OCDatabaseVersion_11_6
		(self.databaseVersion == OCDatabaseVersionUnknown) ||

	        // Database version < OCDatabaseVersionLatest => needs db update
	        ((self.databaseVersion != OCDatabaseVersionUnknown) && (self.databaseVersion < OCDatabaseVersionLatest))
	);
}

- (BOOL)needsHostUpdate
{
	return ((self.databaseVersion != OCDatabaseVersionUnknown) && (self.databaseVersion > OCDatabaseVersionLatest)); // Database version > OCDatabaseVersionLatest => from newer app version
}

- (void)upgradeDatabaseWithStatusHandler:(OCBookmarkStatusHandler)statusHandler
{
	[OCCoreManager.sharedCoreManager scheduleOfflineOperation:^(OCBookmark * _Nonnull bookmark, dispatch_block_t  _Nonnull completionHandler) {
		OCVault *vault = [[OCVault alloc] initWithBookmark:self];

		vault.database.sqlDB.busyStatusHandler = ^(NSProgress * _Nullable progress) {
			statusHandler(nil, progress);
		};

		[vault openWithCompletionHandler:^(id sender, NSError *openError) {
			[vault closeWithCompletionHandler:^(id sender, NSError *error) {
				vault.database.sqlDB.busyStatusHandler = nil;

				statusHandler(openError, nil);
			}];
		}];
	} forBookmark:self];
}

@end
