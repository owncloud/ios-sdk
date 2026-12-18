//
//  OCDatabase+Diagnostic.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 31.07.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

#import "OCDatabase+Diagnostic.h"
#import "OCMacros.h"
#import "OCSQLiteDB.h"
#import "OCSQLiteTransaction.h"
#import "OCSQLiteResultSet.h"

@implementation OCDatabase (Diagnostic)

- (NSArray<OCDiagnosticNode *> *)diagnosticNodesWithContext:(OCDiagnosticContext *)context
{
	NSMutableArray<OCDiagnosticNode *> *nodes = [NSMutableArray new];

	OCWaitInitAndStartTask(dbDiagnostic);

	[self.sqlDB executeTransaction:[OCSQLiteTransaction transactionWithQueries:@[
		// Files, folder and removed count
		[OCSQLiteQuery query:@"SELECT type, COUNT(*) AS cnt, removed FROM metaData GROUP BY type, removed" withParameters:nil resultHandler:^(OCSQLiteDB *db, NSError *error, OCSQLiteTransaction *transaction, OCSQLiteResultSet *resultSet) {
			__block NSUInteger totalItems = 0;
			__block NSUInteger removedItems = 0;

			[resultSet iterateUsing:^(OCSQLiteResultSet * _Nonnull resultSet, NSUInteger line, OCSQLiteRowDictionary  _Nonnull rowDictionary, BOOL * _Nonnull stop) {
				NSUInteger cnt = OCTypedCast(rowDictionary[@"cnt"], NSNumber).unsignedIntegerValue;
				OCItemType type = OCTypedCast(rowDictionary[@"type"], NSNumber).integerValue;
				BOOL removed = OCTypedCast(rowDictionary[@"removed"], NSNumber).boolValue;

				if (!removed)
				{
					switch (type)
					{
						case OCItemTypeFile:
							[nodes addObject:[OCDiagnosticNode withLabel:OCLocalizedString(@"Files",nil) content:@(cnt).stringValue]];
						break;

						case OCItemTypeCollection:
							cnt -= 1; // do not count the root folder
							[nodes addObject:[OCDiagnosticNode withLabel:OCLocalizedString(@"Folders",nil) content:@(cnt).stringValue]];
						break;
					}
				}
				else
				{
					removedItems += cnt;
				}

				totalItems += cnt;
			} error:NULL];

			if (totalItems > 0)
			{
				[nodes addObject:[OCDiagnosticNode withLabel:OCLocalizedString(@"Total Items",nil) content:@(totalItems).stringValue]];
			}

			if (removedItems > 0)
			{
				[nodes addObject:[OCDiagnosticNode withLabel:OCLocalizedString(@"Removed Items",nil) content:@(removedItems).stringValue]];
			}
		}],

		// Update jobs
		[OCSQLiteQuery query:@"SELECT COUNT(*) AS cnt FROM updateJobs" withParameters:nil resultHandler:^(OCSQLiteDB *db, NSError *error, OCSQLiteTransaction *transaction, OCSQLiteResultSet *resultSet) {
			__block NSUInteger updateJobs = 0;

			[resultSet iterateUsing:^(OCSQLiteResultSet * _Nonnull resultSet, NSUInteger line, OCSQLiteRowDictionary  _Nonnull rowDictionary, BOOL * _Nonnull stop) {
				updateJobs += OCTypedCast(rowDictionary[@"cnt"], NSNumber).unsignedIntegerValue;
			} error:NULL];

			[nodes addObject:[OCDiagnosticNode withLabel:OCLocalizedString(@"Scheduled folder scans",nil) content:@(updateJobs).stringValue]];
		}]

	] type:OCSQLiteTransactionTypeDeferred completionHandler:^(OCSQLiteDB * _Nonnull db, OCSQLiteTransaction * _Nonnull transaction, NSError * _Nullable error) {
		OCWaitDidFinishTask(dbDiagnostic);
	}]];

	OCWaitForCompletion(dbDiagnostic);

	// Database file sizes
	NSNumber *databaseFileSize = [self.databaseURL resourceValuesForKeys:@[ NSURLFileSizeKey] error:NULL][NSURLFileSizeKey];
	NSNumber *thumbnailDatabaseFileSize = [self.thumbnailDatabaseURL resourceValuesForKeys:@[ NSURLFileSizeKey] error:NULL][NSURLFileSizeKey];
	NSURL *databaseURL = self.databaseURL;
	NSURL *thumbnailDatabaseURL = self.thumbnailDatabaseURL;

	[nodes addObject:[OCDiagnosticNode withLabel:OCLocalizedString(@"Database size",nil) content:[NSByteCountFormatter stringFromByteCount:databaseFileSize.longLongValue countStyle:NSByteCountFormatterCountStyleFile]]];
	[nodes addObject:[OCDiagnosticNode withLabel:OCLocalizedString(@"Thumbnail database size",nil) content:[NSByteCountFormatter stringFromByteCount:thumbnailDatabaseFileSize.longLongValue countStyle:NSByteCountFormatterCountStyleFile]]];

	[nodes addObject:[OCDiagnosticNode withLabel:OCLocalizedString(@"Vacuum",nil) action:^(OCDiagnosticContext * _Nullable context) {
		if (context.database != nil)
		{
			[context.database.sqlDB executeQueryString:@"VACUUM"];
		}
		else
		{
			void (^VacuumDB)(NSURL *databaseURL) = ^(NSURL *dbFileURL){
				OCSQLiteDB *sqlDB;

				if ((sqlDB = [[OCSQLiteDB alloc] initWithURL:dbFileURL]) != nil)
				{
					[sqlDB openWithFlags:OCSQLiteOpenFlagsDefault completionHandler:^(OCSQLiteDB * _Nonnull db, NSError * _Nullable error) {
						__weak OCSQLiteDB *weakSelf = db;

						OCWTLog(@[@"Vacuum"], @"Opened %@", db.databaseURL);

						db.maxBusyRetryTimeInterval = 10; // Avoid busy timeout if another process performs large changes
						[db executeQueryString:@"PRAGMA synchronous=FULL"]; // Force checkpoint / synchronization after every transaction

						OCWTLog(@[@"Vacuum"], @"Vacuuming %@", db.databaseURL);
						[db executeQueryString:@"VACUUM"];

						[sqlDB closeWithCompletionHandler:^(OCSQLiteDB * _Nonnull db, NSError * _Nullable error) {
							OCWTLog(@[@"Vacuum"], @"Closing %@", sqlDB.databaseURL);
						}];
					}];
				}
			};

			VacuumDB(databaseURL);
			VacuumDB(thumbnailDatabaseURL);
		}
	}]];

	return (nodes);
}

@end
