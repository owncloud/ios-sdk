//
//  OCSignalManager.h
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
#import "OCSignalConsumer.h"
#import "OCKeyValueStore.h"
#import "OCTypes.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCSignalManager : NSObject

@property(strong, readonly) OCKeyValueStore *keyValueStore;
@property(strong, nullable) dispatch_queue_t deliveryQueue; //!< Queue to schedule remotely scheduled signal delivery on

- (instancetype)initWithKeyValueStore:(OCKeyValueStore *)keyValueStore deliveryQueue:(nullable dispatch_queue_t)deliveryQueue;

#pragma mark - Consumer
- (void)addConsumer:(OCSignalConsumer *)consumer;

- (void)removeConsumer:(OCSignalConsumer *)consumer;
- (void)removeConsumerWithUUID:(OCSignalConsumerUUID)consumerUUID;
- (void)removeConsumersWithRunIdentifier:(OCCoreRunIdentifier)runIdentifier otherThan:(BOOL)otherThan;
- (void)removeConsumersWithComponentIdentifier:(OCAppComponentIdentifier)componentIdentifier;
- (void)removeConsumersForSignalUUID:(OCSignalUUID)signalUUID;

#pragma mark - Signals
- (void)postSignal:(OCSignal *)signal; //!< Post signal. May immediately trigger local consumers.

- (void)setNeedsSignalDelivery;
- (void)deliverSignals;

@end

extern OCKeyValueStoreKey OCKeyValueStoreKeySignals;

NS_ASSUME_NONNULL_END
