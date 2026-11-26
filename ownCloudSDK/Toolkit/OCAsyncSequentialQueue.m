//
//  OCAsyncSequentialQueue.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 16.01.19.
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

#import "OCAsyncSequentialQueue.h"
#import "OCLogger.h"

@interface OCAsyncSequentialQueue ()
{
	OCAsyncSequentialQueueExecutor _executor;

	BOOL _busy;
	NSMutableArray<OCAsyncSequentialQueueJob> *_queuedJobs;
}

@end

@implementation OCAsyncSequentialQueue

@synthesize executor = _executor;

#pragma mark - Init
- (instancetype)init
{
	return ([self initWithQueue:dispatch_get_main_queue()]);
}

- (instancetype)initWithQueue:(dispatch_queue_t)dispatchQueue
{
	if ((self = [super init]) != nil)
	{
		self.executor = ^(OCAsyncSequentialQueueJob  _Nonnull job, dispatch_block_t  _Nonnull completionHandler) {
			dispatch_async(dispatchQueue, ^{
				job(completionHandler);
			});
		};

		_queuedJobs = [NSMutableArray new];
	}

	return(self);
}

#pragma mark - Job execution
- (void)async:(OCAsyncSequentialQueueJob)job
{
	BOOL runNextJob = NO;

	@synchronized (self)
	{
		[_queuedJobs addObject:[job copy]];

		if (!_busy)
		{
			runNextJob = YES;
			_busy = YES;
		}
	}

	if (runNextJob)
	{
		[self runNextJob];
	}
}

- (void)runNextJob
{
	OCAsyncSequentialQueueJob nextJob = nil;

	@synchronized (self)
	{
		if (_queuedJobs.count > 0)
		{
			if ((nextJob = _queuedJobs.firstObject) != nil)
			{
				[_queuedJobs removeObjectAtIndex:0];
			}
		}
		else
		{
			_busy = NO;
		}
	}

	if (nextJob != nil)
	{
		__block BOOL didRunNext = NO;

		self.executor(nextJob, ^{
			if (!didRunNext)
			{
				didRunNext = YES;
				[self runNextJob];
			}
			else
			{
				OCLogError(@"OCAsyncSequentialQueueJob completionHandler called multiple times. Backtrace: %@", NSThread.callStackSymbols);
			}
		});
	}
}

@end
