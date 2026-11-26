//
//  OCCoreConnectionStatusSignalProvider.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 06.12.18.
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
#import "OCCore.h"

NS_ASSUME_NONNULL_BEGIN

typedef OCCoreConnectionStatusSignalState(^OCCoreConnectionStatusSignalStateProvider)(OCCoreConnectionStatusSignalProvider *provider);

@interface OCCoreConnectionStatusSignalProvider : NSObject
{
	__weak OCCore *_core;
	OCCoreConnectionStatusSignal _signal;
	OCCoreConnectionStatusSignalState _state;

	OCCoreConnectionStatusSignalStateProvider _stateProvider;
}

@property(nullable,weak) OCCore *core;
@property(readonly) OCCoreConnectionStatusSignal signal;
@property(assign,nonatomic) OCCoreConnectionStatusSignalState state;
@property(strong,nonatomic,nullable) NSString *shortDescription; //!< An optional short description describing the state.

#pragma mark - Init
- (instancetype)initWithSignal:(OCCoreConnectionStatusSignal)signal initialState:(OCCoreConnectionStatusSignalState)initialState stateProvider:(nullable OCCoreConnectionStatusSignalStateProvider)stateProvider;

#pragma mark - Events
- (void)providerWillBeAdded;
- (void)providerWasAdded;
- (void)providerWillBeRemoved;
- (void)providerWasRemoved;

@end

NS_ASSUME_NONNULL_END
