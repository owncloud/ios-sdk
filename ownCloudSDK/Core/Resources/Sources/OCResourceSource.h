//
//  OCResourceSource.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.02.21.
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

#import <Foundation/Foundation.h>
#import "OCResourceTypes.h"
#import "OCResource.h"
#import "OCResourceRequest.h"
#import "OCEvent.h"
#import "OCResourceManagerJob.h"

@class OCCore;
@class OCResourceManager;

NS_ASSUME_NONNULL_BEGIN

typedef void(^OCResourceSourceResultHandler)(NSError * _Nullable error, OCResource * _Nullable resource);

typedef NS_ENUM(NSInteger, OCResourceSourcePriority)
{
	OCResourceSourcePriorityNone = 0, //!< Do not use source
	OCResourceSourcePriorityRemote = 100, //!< Source fetches resource remotely
	OCResourceSourcePriorityLocalFallback = 200, //!< Source returns a locally generated fallback resource
	OCResourceSourcePriorityLocal = 300, //!< Source returns a locally generated resource
	OCResourceSourcePriorityLocalCache = 400, //!< Source returns resource from local cache
	OCResourceSourcePriorityInstant = 500 //!< Source makes a resource available instantly (for trivial fallback resources)
};

@interface OCResourceSource : NSObject <OCEventHandler>

@property(weak,nullable) OCResourceManager *manager;

@property(strong,readonly) OCResourceSourceIdentifier identifier;
@property(strong,readonly) OCResourceType type;

@property(weak,nullable) OCCore *core;
@property(readonly,strong) OCEventHandlerIdentifier eventHandlerIdentifier;

- (instancetype)initWithCore:(OCCore *)core;

- (OCResourceSourcePriority)priorityForType:(OCResourceType)type; //!< Returns the priority with which the source should be used, allowing to establish an ordering
- (OCResourceQuality)qualityForRequest:(OCResourceRequest *)request; //!< Returns which quality the source can deliver the requested resource in

- (void)provideResourceForRequest:(OCResourceRequest *)request resultHandler:(OCResourceSourceResultHandler)resultHandler; //!< Returns the resource for a request

#pragma mark - Event handler convenience integration
@property(readonly,nonatomic) BOOL shouldRegisterEventHandler;

- (void)registerEventHandler;
- (void)unregisterEventHandler;

@end

NS_ASSUME_NONNULL_END
