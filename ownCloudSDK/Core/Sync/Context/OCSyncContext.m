//
//  OCSyncContext.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.06.18.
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

#import "OCSyncContext.h"
#import "OCLogger.h"
#import "OCSyncRecord.h"
#import "OCSyncIssue.h"
#import "OCWaitConditionIssue.h"

@implementation OCSyncContext
{
	BOOL _canHandleErrors;
	NSMutableArray <OCSyncContextActionsCompletionHandler> *_actionsCompletionHandler;
}

+ (instancetype)preflightContextWithSyncRecord:(OCSyncRecord *)syncRecord
{
	OCSyncContext *syncContext = [OCSyncContext new];

	syncContext.syncRecord = syncRecord;
	syncContext->_canHandleErrors = YES;

	return (syncContext);
}

+ (instancetype)schedulerContextWithSyncRecord:(OCSyncRecord *)syncRecord
{
	OCSyncContext *syncContext = [OCSyncContext new];

	syncContext.syncRecord = syncRecord;

	return (syncContext);
}

+ (instancetype)descheduleContextWithSyncRecord:(OCSyncRecord *)syncRecord
{
	OCSyncContext *syncContext = [OCSyncContext new];

	syncContext.syncRecord = syncRecord;

	return (syncContext);
}

+ (instancetype)eventHandlingContextWith:(OCSyncRecord *)syncRecord event:(OCEvent *)event
{
	OCSyncContext *syncContext = [OCSyncContext new];

	syncContext.syncRecord = syncRecord;
	syncContext.event = event;

	return (syncContext);
}

+ (instancetype)waitConditionRecoveryContextWith:(OCSyncRecord *)syncRecord
{
	OCSyncContext *syncContext = [OCSyncContext new];

	syncContext.syncRecord = syncRecord;

	return (syncContext);
}

- (void)addWaitCondition:(OCWaitCondition *)waitCondition
{
	@synchronized(self)
	{
		if (_queuedWaitConditions == nil)
		{
			_queuedWaitConditions = [NSMutableArray new];
		}

		[_queuedWaitConditions addObject:waitCondition];
	}
}

- (void)addSyncIssue:(OCSyncIssue *)syncIssue
{
	if (syncIssue == nil) { return; }

	[self addWaitCondition:[syncIssue makeWaitCondition]];
}

- (void)addContextActionsCompletionHandler:(OCSyncContextActionsCompletionHandler)completionHandler
{
	@synchronized(self)
	{
		if (_actionsCompletionHandler == nil) {
			_actionsCompletionHandler = [NSMutableArray new];
		}

		[_actionsCompletionHandler addObject:completionHandler];
	}
}

- (void)runContextCompletionHandlers
{
	NSMutableArray<OCSyncContextActionsCompletionHandler> *completionHandlers;

	@synchronized (self)
	{
		completionHandlers = _actionsCompletionHandler;
		_actionsCompletionHandler = nil;
	}

	if (completionHandlers == nil) { return; }

	for (OCSyncContextActionsCompletionHandler completionHandler in completionHandlers)
	{
		completionHandler();
	}
}

#pragma mark - State
- (void)transitionToState:(OCSyncRecordState)state withWaitConditions:(nullable NSArray <OCWaitCondition *> *)waitConditions
{
	@synchronized(self)
	{
		if ((waitConditions != nil) && (_queuedWaitConditions != nil) && (_queuedWaitConditions != waitConditions))
		{
			[_queuedWaitConditions addObjectsFromArray:waitConditions];
			waitConditions = _queuedWaitConditions;
			_queuedWaitConditions = nil;
		}
		else if ((waitConditions == nil) && (_queuedWaitConditions.count > 0))
		{
			waitConditions = _queuedWaitConditions;
			_queuedWaitConditions = nil;
		}
	}

	[_syncRecord transitionToState:state withWaitConditions:waitConditions];
	_updateStoredSyncRecordAfterItemUpdates = YES;
}

- (void)completeWithError:(nullable NSError *)error core:(OCCore *)core item:(nullable OCItem *)item parameter:(nullable id)parameter
{
	[_syncRecord completeWithError:error core:core item:item parameter:parameter];
	_updateStoredSyncRecordAfterItemUpdates = YES;
}

- (void)setError:(NSError *)error
{
	_error = error;

	if (!_canHandleErrors)
	{
		OCLogError(@"Error set to sync context that doesn't handle them: error=%@", error);
	}
}

@end
