//
//  OCDataSourceSnapshot.h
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
#import "OCDataTypes.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCDataSourceSnapshot : NSObject

@property(assign) NSUInteger numberOfItems;

@property(strong) NSArray<OCDataItemReference> *items; //!< The current item references at the time of snapshot in their then current order

@property(strong,nullable) NSSet<OCDataItemReference> *addedItems; //!< Added items since last snapshot
@property(strong,nullable) NSSet<OCDataItemReference> *updatedItems; //!< Updated items since last snapshot
@property(strong,nullable) NSSet<OCDataItemReference> *removedItems; //!< Removed items since last snapshot

@property(strong,nullable) NSDictionary<OCDataSourceSpecialItem, id<OCDataItem>> *specialItems; //!< The current special items at the time of snapshot

@end

NS_ASSUME_NONNULL_END
