//
//  OCCoreItemListTask.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 02.04.18.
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
#import "OCTypes.h"
#import "OCItem.h"
#import "OCCoreItemList.h"
#import "OCActivity.h"
#import "OCHTTPTypes.h"

@class OCCore;
@class OCCoreItemListTask;
@class OCCoreDirectoryUpdateJob;

typedef NS_ENUM(NSUInteger, OCCoreTaskMergeStatus)
{
	OCCoreTaskMergeStatusWaiting,
	OCCoreTaskMergeStatusMerged
};

typedef void(^OCCoreItemListTaskChangeHandler)(OCCore *core, OCCoreItemListTask *task);

@interface OCCoreItemListTask : NSObject <OCActivitySource>

@property(weak) OCCore *core;
@property(strong) OCLocation *location;

@property(strong) OCCoreDirectoryUpdateJob *updateJob;

@property(strong) OCHTTPRequestGroupID groupID;

@property(strong) OCCoreItemList *cachedSet;
@property(strong) OCCoreItemList *retrievedSet;

@property(assign) OCCoreTaskMergeStatus mergeStatus;

@property(strong) NSNumber *syncAnchorAtStart;

@property(copy) OCCoreItemListTaskChangeHandler changeHandler;

@property(strong) OCCoreItemListTask *nextItemListTask;

- (instancetype)initWithCore:(OCCore *)core location:(OCLocation *)location updateJob:(OCCoreDirectoryUpdateJob *)updateJob;

- (void)update;

- (void)forceUpdateCacheSet;
- (void)forceUpdateRetrievedSet;

- (void)_updateCacheSet;

- (void)updateIfNew;

@end
