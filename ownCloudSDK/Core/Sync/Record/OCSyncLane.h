//
//  OCSyncLane.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 29.04.19.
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
#import "OCLogger.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCSyncLane : NSObject <NSSecureCoding, OCLogPrivacyMasking>

@property(nullable,strong) OCSyncLaneID identifier;	//!< The database ID of the sync lane, uniquely identifying the lane
@property(nullable,strong) NSSet <OCSyncLaneID> *afterLanes; //!< The sync lanes this lane waits to complete before starting
@property(nullable,strong) NSSet <OCSyncLaneTag> *tags;	//!< The lane tags covered by sync lane

#pragma mark - Tag interface
- (BOOL)coversTags:(nullable NSSet <OCSyncLaneTag> *)tags prefixMatches:(nullable NSUInteger *)outPrefixMatches identicalTags:(nullable NSUInteger *)outIdenticalMatches; //!< Returns YES if the set includes any tags covered by the tags of the lane. Returns kind of matches via passed in integer pointers.
- (void)extendWithTags:(nullable NSSet <OCSyncLaneTag> *)tags;	//!< Extends the lane's tags with the passed tags

@end

NS_ASSUME_NONNULL_END
