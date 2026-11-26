//
//  OCItemPolicyProcessorVacuum.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.07.19.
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

#import "OCItemPolicyProcessorVacuum.h"

@interface OCItemPolicyProcessorVacuum ()
{
	NSMutableArray<OCDatabaseID> *_purgeDatabaseIDs;
}
@end

@implementation OCItemPolicyProcessorVacuum

+ (void)load
{
	[self registerOCClassSettingsDefaults:@{
		OCClassSettingsKeyItemPolicyVacuumSyncAnchorTTL : @(OCSyncAnchorTimeToLiveInSeconds)
	} metadata:@{
		OCClassSettingsKeyItemPolicyVacuumSyncAnchorTTL : @{
			OCClassSettingsMetadataKeyType 	      	 : OCClassSettingsMetadataTypeInteger,
			OCClassSettingsMetadataKeyDescription 	 : @"Number of seconds since the removal of an item after which the metadata entry may be finally removed.",
			OCClassSettingsMetadataKeyCategory    	 : @"Policies",
			OCClassSettingsMetadataKeyStatus	 : OCClassSettingsKeyStatusDebugOnly
		}
	}];
}

- (instancetype)initWithCore:(OCCore *)core
{
	if ((self = [super initWithKind:OCItemPolicyKindVacuum core:core]) != nil)
	{
		[self _refreshCleanupCondition];
	}

	return (self);
}

#pragma mark - Condition creation and refresh
- (void)_refreshCleanupCondition
{
	NSNumber *vacuumSyncAnchorTTLNumber;
	NSUInteger syncAnchorTTL = OCSyncAnchorTimeToLiveInSeconds;

	if ((vacuumSyncAnchorTTLNumber = [self classSettingForOCClassSettingsKey:OCClassSettingsKeyItemPolicyVacuumSyncAnchorTTL]) != nil)
	{
		if (vacuumSyncAnchorTTLNumber.integerValue > 0)
		{
			syncAnchorTTL = vacuumSyncAnchorTTLNumber.unsignedIntegerValue;
		}
	}

	// Cleanup if: removed && (mdTimestamp < (now-SyncAnchorTTL))
	self.cleanupCondition = [OCQueryCondition require:@[
		// Item is "removed" from database
		[OCQueryCondition where:OCItemPropertyNameRemoved isEqualTo:@(YES)],

		// Last change to the item (incl. switching to "removed" is at least OCSyncAnchorTimeToLiveInSeconds ago
		[OCQueryCondition where:OCItemPropertyNameDatabaseTimestamp isLessThan:@(((NSUInteger)NSDate.timeIntervalSinceReferenceDate)-syncAnchorTTL)]
	]];
}

#pragma mark - Trigger
- (OCItemPolicyProcessorTrigger)triggerMask
{
	return (OCItemPolicyProcessorTriggerItemListUpdateCompleted |
		OCItemPolicyProcessorTriggerItemListUpdateCompletedWithoutChanges);
}

#pragma mark - Events
- (void)willEnterTrigger:(OCItemPolicyProcessorTrigger)trigger
{
	[self _refreshCleanupCondition];
}

#pragma mark - Cleanup handling
- (void)performCleanupOn:(OCItem *)cleanupItem withTrigger:(OCItemPolicyProcessorTrigger)trigger
{
	if ((cleanupItem.activeSyncRecordIDs.count == 0) && // Make sure there's no still ongoing sync activity (like f.ex. a Delete that hasn't completed yet) before removal
	    cleanupItem.removed) // Make double-sure this item has been marked as removed already
	{
		NSError *error = nil;

		OCLogDebug(@"Vacuuming %@…", OCLogPrivate(cleanupItem));

		// Remove
		if (cleanupItem.type == OCItemTypeFile)
		{
			error = [self.core deleteDirectoryForItem:cleanupItem]; // will return nil if the directory does not exist or was successfully removed
		}

		if (error == nil)
		{
			if (_purgeDatabaseIDs == nil)
			{
				_purgeDatabaseIDs = [NSMutableArray new];
			}

			[_purgeDatabaseIDs addObject:cleanupItem.databaseID];
		}
		else
		{
			OCLogError(@"Vacuuming %@ failed due to error=%@", OCLogPrivate(cleanupItem), error);
		}
	}
}

- (void)endCleanupWithTrigger:(OCItemPolicyProcessorTrigger)trigger
{
	if (_purgeDatabaseIDs != nil)
	{
		// Purge from database in a single transaction
		OCLogDebug(@"Vacuuming items with database IDs %@", _purgeDatabaseIDs);

		[self.core.vault.database purgeCacheItemsWithDatabaseIDs:_purgeDatabaseIDs completionHandler:nil];
		_purgeDatabaseIDs = nil;
	}
}

@end

OCItemPolicyKind OCItemPolicyKindVacuum = @"vacuum";

OCClassSettingsKey OCClassSettingsKeyItemPolicyVacuumSyncAnchorTTL = @"vacuum-sync-anchor-ttl";
