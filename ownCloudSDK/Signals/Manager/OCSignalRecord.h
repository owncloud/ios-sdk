//
//  OCSignalRecord.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 28.09.20.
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
#import "OCSignal.h"
#import "OCSignalConsumer.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCSignalRecord : NSObject <NSSecureCoding>

@property(readonly,strong) OCSignalUUID signalUUID;

@property(strong,nullable) OCSignal *signal;

@property(strong,nullable) NSArray<OCSignalConsumer *> *consumers;

- (instancetype)initWithSignalUUID:(OCSignalUUID)signalUUID;

- (void)addConsumer:(OCSignalConsumer *)consumer;

- (void)removeConsumer:(OCSignalConsumer *)consumer;
- (BOOL)removeConsumersMatching:(BOOL(^)(OCSignalConsumer *storedConsumer))matcher onlyFirstMatch:(BOOL)onlyFirstMatch;

@end

NS_ASSUME_NONNULL_END
