//
//  OCRateLimiter.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 07.03.19.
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

#import "OCRateLimiter.h"

@interface OCRateLimiter ()
{
	NSTimeInterval _lastTime;
	BOOL _nextInvocationScheduled;
	dispatch_block_t _invocationBlock;
}

@end

@implementation OCRateLimiter

- (instancetype)initWithMinimumTime:(NSTimeInterval)minimumTime
{
	if ((self = [super init]) != nil)
	{
		_minimumTime = minimumTime;
	}

	return (self);
}

- (void)runRateLimitedBlock:(dispatch_block_t)block
{
	NSTimeInterval nowTimeInterval = [NSDate timeIntervalSinceReferenceDate];
	BOOL perform = NO, schedule = NO;
	NSTimeInterval timeSinceLast, timeUntilNext;

	@synchronized(self)
	{
		timeSinceLast = nowTimeInterval - _lastTime;
		timeUntilNext = _minimumTime - timeSinceLast;

		if (((_lastTime == 0) || (timeSinceLast >= _minimumTime)) && !_nextInvocationScheduled)
		{
			_lastTime = nowTimeInterval;
			perform = YES;
		}
		else
		{
			_invocationBlock = [block copy];

			if (!_nextInvocationScheduled)
			{
				_nextInvocationScheduled = YES;

				schedule = YES;
			}
		}
	}

	if (perform)
	{
		if (block != nil)
		{
			block();
		}
	}
	else if (schedule)
	{
		NSTimeInterval timeUntil = timeUntilNext * ((NSTimeInterval) NSEC_PER_SEC);

		dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)timeUntil), dispatch_get_global_queue(QOS_CLASS_DEFAULT, 0), ^{
			dispatch_block_t block = nil;

			@synchronized(self)
			{
				block = self->_invocationBlock;
				self->_invocationBlock = nil;

				self->_lastTime = [NSDate timeIntervalSinceReferenceDate];
				self->_nextInvocationScheduled = NO;
			}

			if (block != nil)
			{
				block();
			}
		});
	}
}

@end
