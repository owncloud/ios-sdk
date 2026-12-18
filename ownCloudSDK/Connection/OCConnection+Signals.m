//
//  OCConnection+Signals.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 09.01.19.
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

#import "OCConnection.h"

@implementation OCConnection (Signals)

- (void)setSignal:(OCConnectionSignalID)signal on:(BOOL)on
{
	BOOL scheduleRequests = NO;

	@synchronized(_signals)
	{
		if ([_signals containsObject:signal] != on)
		{
			if (on)
			{
				[_signals addObject:signal];
			}
			else
			{
				[_signals removeObject:signal];
			}

			scheduleRequests = YES;
		}
	}

	if (scheduleRequests)
	{
		[self _scheduleRequestsOnQueues];
	}
}

- (void)updateSignalsWith:(NSSet <OCConnectionSignalID> *)allSignals
{
	BOOL scheduleRequests = NO;

	@synchronized(_signals)
	{
		if (![allSignals isEqualToSet:_signals])
		{
			[_signals removeAllObjects];
			[_signals unionSet:allSignals];

			scheduleRequests = YES;
		}
	}

	if (scheduleRequests)
	{
		[self _scheduleRequestsOnQueues];
	}
}

- (BOOL)isSignalOn:(OCConnectionSignalID)signal
{
	@synchronized(_signals)
	{
		return ([_signals containsObject:signal]);
	}
}

- (BOOL)meetsSignalRequirements:(NSSet<OCConnectionSignalID> *)requiredSignals
{
	if (requiredSignals == nil)
	{
		return (YES);
	}

	@synchronized(_signals)
	{
		return ([requiredSignals isSubsetOfSet:_signals]);
	}
}

- (void)_scheduleRequestsOnQueues
{
	[[self allHTTPPipelines] makeObjectsPerformSelector:@selector(setPipelineNeedsScheduling)];
}

@end
