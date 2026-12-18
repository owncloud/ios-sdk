//
//  OCHTTPPipelineTaskCache.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 08.02.19.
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

#import "OCHTTPPipelineTaskCache.h"
#import "OCHTTPPipelineTask.h"

@implementation OCHTTPPipelineTaskCache

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_taskByTaskID = [NSMutableDictionary new];
	}

	return (self);
}

- (instancetype)initWithBackend:(OCHTTPPipelineBackend *)backend
{
	if ((self = [self init]) != nil)
	{
		_backend = backend;
		_bundleIdentifier = backend.bundleIdentifier;
	}

	return (self);
}

- (BOOL)taskQualifiesForCaching:(OCHTTPPipelineTask *)task
{
	return ((task.taskID != nil) && ([task.bundleID isEqual:_bundleIdentifier]) && (task.request.identifier != nil));
}

- (void)updateWithTask:(OCHTTPPipelineTask *)task remove:(BOOL)remove
{
	if ([self taskQualifiesForCaching:task])
	{
		@synchronized(_taskByTaskID)
		{
			if (remove)
			{
				[_taskByTaskID removeObjectForKey:task.taskID];
			}
			else
			{
				_taskByTaskID[task.taskID] = task;
			}
		}
	}
}

- (nullable OCHTTPPipelineTask *)cachedTaskForPipelineTaskID:(OCHTTPPipelineTaskID)taskID
{
	OCHTTPPipelineTask *task = nil;

	if (taskID != nil)
	{
		@synchronized(_taskByTaskID)
		{
			task = _taskByTaskID[taskID];
		}
	}

	return (task);
}

- (void)removeAllTasksForPipeline:(OCHTTPPipelineID)pipelineID partition:(OCHTTPPipelinePartitionID)partitionID
{
	@synchronized(self)
	{
		NSMutableArray <OCHTTPPipelineTaskID> *removeTaskIDs = [NSMutableArray new];

		[_taskByTaskID enumerateKeysAndObjectsUsingBlock:^(OCHTTPPipelineTaskID taskID, OCHTTPPipelineTask *task, BOOL * _Nonnull stop) {
			if ([task.pipelineID isEqual:pipelineID] && [task.partitionID isEqual:partitionID])
			{
				[removeTaskIDs addObject:taskID];
			}
		}];

		[_taskByTaskID removeObjectsForKeys:removeTaskIDs];
	}
}

@end
