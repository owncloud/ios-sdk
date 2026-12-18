//
//  OCCoreDirectoryUpdateJob.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.05.19.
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

#import <Foundation/Foundation.h>
#import "OCTypes.h"
#import "OCLocation.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSNumber* OCCoreDirectoryUpdateJobID;

@interface OCCoreDirectoryUpdateJob : NSObject

@property(nullable,strong) OCCoreDirectoryUpdateJobID identifier;
@property(strong) OCLocation *location;

@property(nonatomic,strong) NSSet<OCCoreDirectoryUpdateJobID> *representedJobIDs; //!< The jobs represented by this job. Typically its own identifier and the identifiers of other jobs it was scheduled for.

@property(nonatomic,readonly) BOOL isForQuery;

+ (instancetype)withLocation:(OCLocation *)location;

- (void)addRepresentedJobID:(nullable OCCoreDirectoryUpdateJobID)jobID;

@end

NS_ASSUME_NONNULL_END
