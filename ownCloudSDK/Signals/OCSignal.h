//
//  OCSignal.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.09.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

typedef NSString* OCSignalUUID;
typedef NSInteger OCSignalRevision;

#define OCSignalRevisionInitial 0
#define OCSignalRevisionNone -1

NS_ASSUME_NONNULL_BEGIN

@interface OCSignal : NSObject <NSSecureCoding>

+ (OCSignalUUID)generateUUID; //!< Generates a signal UUID 

@property(readonly,strong) OCSignalUUID uuid;
@property(readonly,nullable,strong) OCCodableDict payload;

@property(assign) OCSignalRevision revision; //!< The revision of the signal. Increments with every update of the signal.
@property(assign) BOOL terminatesConsumersAfterDelivery; //!< Indicating if this signal should "terminate" (remove) the consumers after the signal has been delivered, f.ex. for one-time calls. Defaults to YES. For status updates, this should be set to NO until the final status is reached (f.ex. progress reaching 100%).

- (instancetype)initWithUUID:(OCSignalUUID)uuid payload:(nullable OCCodableDict)payload;

@end

NS_ASSUME_NONNULL_END
