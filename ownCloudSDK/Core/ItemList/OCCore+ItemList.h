//
//  OCCore+ItemList.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 23.07.18.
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

#import "OCCore.h"
#import "OCLockManager.h"
#import "OCLockRequest.h"

NS_ASSUME_NONNULL_BEGIN

@class OCMeasurement;

@interface OCCore (ItemList)

#pragma mark - Item List Tasks
- (void)scheduleItemListTaskForLocation:(OCLocation *)location forDirectoryUpdateJob:(nullable OCCoreDirectoryUpdateJob *)directoryUpdateJob withMeasurement:(nullable OCMeasurement *)measurement;
- (void)handleUpdatedTask:(OCCoreItemListTask *)task;

- (void)queueRequestJob:(OCAsyncSequentialQueueJob)requestJob;

#pragma mark - Check for updates
- (void)startCheckingForUpdates; //!< Checks the root directory for a changed ETag and recursively traverses the entire tree for all updated and new items.
- (void)fetchUpdatesWithCompletionHandler:(nullable OCCoreItemListFetchUpdatesCompletionHandler)completionHandler; //!< Checks the root directory for a changed ETag and recursively traverses the entire tree for all updated and new items. Calls a completionHandler when done. On ocis systems, loads the drive list and looks for updates.

- (void)_handleRetrieveItemListEvent:(OCEvent *)event sender:(id)sender;

#pragma mark - Update Scans
- (void)scheduleUpdateScanForLocation:(OCLocation *)location waitForNextQueueCycle:(BOOL)waitForNextQueueCycle;
- (void)recoverPendingUpdateJobs;

- (void)coordinatedScanForChanges;
- (void)shutdownCoordinatedScanForChanges;

@end

@interface OCCore (ItemListInternal)
- (void)scheduleNextItemListTask;
@end

extern OCActivityIdentifier OCActivityIdentifierPendingServerScanJobsSummary; //!< The activity reporting the progress of background checks for updates

extern OCKeyValueStoreKey OCKeyValueStoreKeyCoreUpdateScheduleRecord;
extern OCLockResourceIdentifier OCLockResourceIdentifierCoreUpdateScan;

NS_ASSUME_NONNULL_END
