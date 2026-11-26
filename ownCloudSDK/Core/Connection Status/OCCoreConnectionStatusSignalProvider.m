//
//  OCCoreConnectionStatusSignalProvider.m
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

#import "OCCoreConnectionStatusSignalProvider.h"
#import "OCCore+ConnectionStatus.h"

@implementation OCCoreConnectionStatusSignalProvider

@synthesize core = _core;
@synthesize signal = _signal;
@synthesize state = _state;

#pragma mark - Init
- (instancetype)initWithSignal:(OCCoreConnectionStatusSignal)signal initialState:(OCCoreConnectionStatusSignalState)initialState stateProvider:(nullable OCCoreConnectionStatusSignalStateProvider)stateProvider
{
	if ((self = [super init]) != nil)
	{
		_signal = signal;
		_state = initialState;

		_stateProvider = [stateProvider copy];
	}

	return (self);
}

#pragma mark - State accessors
- (OCCoreConnectionStatusSignalState)state
{
	if (_stateProvider != nil)
	{
		return (_stateProvider(self));
	}

	return (_state);
}

- (void)setState:(OCCoreConnectionStatusSignalState)state
{
	if (_state != state)
	{
		_state = state;
		[self.core recomputeConnectionStatus];
	}
}

- (void)setShortDescription:(NSString *)shortDescription
{
	if (![_shortDescription isEqual:shortDescription])
	{
		_shortDescription = shortDescription;
		[self.core recomputeConnectionStatus];
	}
}

#pragma mark - Events
- (void)providerWillBeAdded
{
}

- (void)providerWasAdded
{
}

- (void)providerWillBeRemoved
{
}

- (void)providerWasRemoved
{
}

@end
