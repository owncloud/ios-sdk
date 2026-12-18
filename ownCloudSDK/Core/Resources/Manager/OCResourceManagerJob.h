//
//  OCResourceManagerJob.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 04.01.22.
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
#import "OCResourceRequest.h"

NS_ASSUME_NONNULL_BEGIN

@class OCResourceManager;
@class OCResourceSource;
@class OCResource;

typedef NS_ENUM(NSInteger, OCResourceManagerJobState)
{
	OCResourceManagerJobStateNew,
	OCResourceManagerJobStateInProgress,
	OCResourceManagerJobStateComplete
};

typedef NSUInteger OCResourceManagerJobSeed;

typedef void(^OCResourceManagerJobCancellationHandler)(void);

@interface OCResourceManagerJob : NSObject

@property(weak,nullable) OCResourceManager *manager;

@property(assign) OCResourceManagerJobState state;
@property(assign) OCResourceManagerJobSeed seed;

@property(strong) NSHashTable<OCResourceRequest *> *requests;
@property(strong) NSMutableArray<OCResourceRequest *> *managedRequests;
@property(weak,nullable,nonatomic) OCResourceRequest *primaryRequest;

@property(assign) OCResourceQuality minimumQuality;

@property(strong,nullable) NSMutableArray<OCResourceSource *> *sources;
@property(strong,nullable) NSNumber *sourcesCursorPosition;

@property(strong,nullable) OCResource *latestResource;
@property(weak,nullable) OCResource *lastStoredResource;

@property(assign,nonatomic) BOOL cancelled;
@property(copy,nullable) OCResourceManagerJobCancellationHandler cancellationHandler;

- (instancetype)initWithPrimaryRequest:(OCResourceRequest *)primaryRequest forManager:(OCResourceManager *)manager;

- (void)addRequest:(OCResourceRequest *)request; //!< Adds an additional request
- (void)replacePrimaryRequestWith:(OCResourceRequest *)request; //!< Replace primary request with this request and start anew
- (void)removeRequest:(OCResourceRequest *)request; //!< Removes a request

- (void)removeRequestsWithLifetime:(OCResourceRequestLifetime)lifetime; //!< For removal of (managed) requests with a lifetime other than OCResourceRequestLifetimeUntilDeallocation

@end

NS_ASSUME_NONNULL_END
