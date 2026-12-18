//
//  OCDataSourceSubscription.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.03.22.
//  Copyright © 2022 ownCloud GmbH. All rights reserved.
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
#import "OCDataSourceSnapshot.h"

@class OCDataSourceSnapshot;
@class OCDataSourceSubscription;

NS_ASSUME_NONNULL_BEGIN

typedef void(^OCDataSourceSubscriptionUpdateHandler)(OCDataSourceSubscription *subscription);

@interface OCDataSourceSubscription : NSObject
{
	NSMutableArray<OCDataItemReference> *_itemRefs;
	NSMutableSet<OCDataItemReference> *_addedItemRefs;
	NSMutableSet<OCDataItemReference> *_updatedItemRefs;
	NSMutableSet<OCDataItemReference> *_removedItemRefs;

	BOOL _needsUpdateHandling;

	BOOL _isInterDataSourceSubscription;
}

@property(class,strong,readonly,nonatomic) dispatch_queue_t defaultUpdateQueue;

@property(weak,nullable) OCDataSource *source;

@property(strong,nullable) dispatch_queue_t updateQueue;
@property(copy,nullable) OCDataSourceSubscriptionUpdateHandler updateHandler;

@property(assign) BOOL trackDifferences;

@property(assign) BOOL terminated;

- (instancetype)initWithSource:(OCDataSource *)source trackDifferences:(BOOL)trackDifferences itemReferences:(nullable NSArray<OCDataItemReference> *)itemRefs updateHandler:(OCDataSourceSubscriptionUpdateHandler)updateHandler onQueue:(nullable dispatch_queue_t)updateQueue;

- (BOOL)hasChangesSinceLastTrackingReset; //!< Returns YES if changes have occured since the last snapshot with change tracking reset. Returns NO otherwise. Will always return NO if .trackDifferences = NO or .terminated = YES.
- (OCDataSourceSnapshot *)snapshotResettingChangeTracking:(BOOL)resetChangeTracking; //!< Returns a snapshot. Added/Updated/Removed items are only filled if .trackDifferences = YES. Pass YES for resetChangeTracking to reset the change tracking. If you pass NO, changes will continue to accumulate.
- (void)terminate; //!< Terminates the subscription. When this call returns, .updateHandler will no longer be called.

@end

NS_ASSUME_NONNULL_END
