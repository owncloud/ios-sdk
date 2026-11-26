//
//  OCSyncContext.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.06.18.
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

#import <Foundation/Foundation.h>
#import "OCCore.h"
#import "OCSyncRecord.h"

@class OCSyncContext;
@class OCSyncIssue;
@class OCWaitCondition;

typedef dispatch_block_t OCSyncContextActionsCompletionHandler;

NS_ASSUME_NONNULL_BEGIN

@interface OCSyncContext : NSObject

// Shared properties (Scheduler + Result Handler)
@property(strong) OCSyncRecord *syncRecord; //!< The sync record to schedule / handle the result for.
@property(nullable,strong,nonatomic) NSError *error; //!< Store any errors that occur here.

// Preflight properties
@property(nullable,strong) NSArray <OCSyncRecord *> *existingRecords; //!< Other existing records that have the same path and action as the sycnRecord
@property(nullable,strong) NSArray <OCSyncRecord *> *removeRecords; //!< After pre-flight, records from .existingRecords that are contained in this array will be removed/descheduled.

// Result Handler properties
@property(nullable,strong) OCEvent *event; //!< Event to handle [Result Handler]
@property(nullable,strong) OCSyncIssue *issue; //!< Sync issue that should be relayed to the user [Result Handler]

// Item changes properties
@property(nullable,strong) NSArray <OCLocation *> *refreshLocations;	//!< List of locations for which a refresh should be requested by the Sync Engine
@property(nullable,strong) NSArray <OCItem *> *addedItems; 		//!< Newly created items (f.ex. after creating a directory or uploading a file), used to update database and queries
@property(nullable,strong) NSArray <OCItem *> *removedItems;  		//!< Removed items (f.ex. after deleting an item), used to update database and queries
@property(nullable,strong) NSArray <OCItem *> *updatedItems;  		//!< Updated items (f.ex. after renaming an item), used to update database and queries

@property(assign) BOOL updateStoredSyncRecordAfterItemUpdates; //!< After processing newItems, removedItems, updatedItems (but not refreshPaths), send .syncRecord to the database for updating (NO by default)

// Wait condition collection
@property(nullable,strong) NSMutableArray <OCWaitCondition *> *queuedWaitConditions;

#pragma mark - Convenienve initializers
+ (instancetype)preflightContextWithSyncRecord:(OCSyncRecord *)syncRecord;
+ (instancetype)schedulerContextWithSyncRecord:(OCSyncRecord *)syncRecord;
+ (instancetype)descheduleContextWithSyncRecord:(OCSyncRecord *)syncRecord;
+ (instancetype)eventHandlingContextWith:(OCSyncRecord *)syncRecord event:(OCEvent *)event;
+ (instancetype)waitConditionRecoveryContextWith:(OCSyncRecord *)syncRecord;

#pragma mark - Add objects
- (void)addWaitCondition:(OCWaitCondition *)waitCondition;
- (void)addSyncIssue:(OCSyncIssue *)syncIssue;

- (void)addContextActionsCompletionHandler:(OCSyncContextActionsCompletionHandler)completionHandler; //!< Adds a block to run after the sync context actions have been completed (f.ex. updates to the database have been completed)
- (void)runContextCompletionHandlers;

#pragma mark - State
- (void)transitionToState:(OCSyncRecordState)state withWaitConditions:(nullable NSArray <OCWaitCondition *> *)waitConditions; //!< Convenience method, calling the same method on .syncRecord, but also adding in .queuedWaitConditins and setting updateStoredSyncRecordAfterItemUpdates to YES.

- (void)completeWithError:(nullable NSError *)error core:(OCCore *)core item:(nullable OCItem *)item parameter:(nullable id)parameter; //!< Convenience method, calling the same method on .syncRecord, but also setting updateStoredSyncRecordAfterItemUpdates to YES.

@end

NS_ASSUME_NONNULL_END
