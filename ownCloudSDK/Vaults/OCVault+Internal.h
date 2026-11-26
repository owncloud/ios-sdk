//
//  OCVault+Internal.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 07.05.19.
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

#import "OCVault.h"
#import "OCFeatureAvailability.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCVault (Internal) <NSFileManagerDelegate>

#pragma mark - Compacting
- (void)compactInContext:(nullable void(^)(void(^blockToRunInContext)(OCSyncAnchor syncAnchor, void(^updateHandler)(NSSet<OCLocalID> *updateDirectoryLocalIDs))))runInContext withSelector:(OCVaultCompactSelector)selector completionHandler:(nullable OCCompletionHandler)completionHandler; //!< Compacts the vault's contents using the selector to determine which items' files to delete. If the vault is used by an online core, make sure to pass a block for runInContext that runs the passed block inside -[OCCore performProtectedSyncBlock:..] to guarantee integrity.

#pragma mark - File Provider
- (void)signalDriveChangesWithAdditions:(NSArray <OCDrive *> *)addedDrives updates:(NSArray<OCDrive *> *)updates removals:(NSArray<OCDrive *> *)removedDrives;
- (void)signalChangesForItems:(NSArray <OCItem *> *)changedItems;

- (void)signalChangesInDirectoriesWithVFSItemIDs:(NSSet <OCVFSItemID> *)changedDirectoriesVFSItemIDs;
#if OC_FEATURE_AVAILABLE_FILEPROVIDER
- (void)signalEnumeratorForContainerItemIdentifier:(OCVFSItemID)changedDirectoryLocalID;
#endif /* OC_FEATURE_AVAILABLE_FILEPROVIDER */

@end

extern NSNotificationName OCVaultDetachedDrivesListChanged; //!< Notification sent when an OCVault's .detachedDrives list has changed. Sent from the thread that modified the list in KVO. The object is the OCVault.
extern NSNotificationName OCVaultSubscribedDrivesListChanged; //!< Notification sent when an OCVault's .subscribedDrivesList has changed. Sent from the thread that modified the list in KVO. The object is the OCVault.

NS_ASSUME_NONNULL_END
