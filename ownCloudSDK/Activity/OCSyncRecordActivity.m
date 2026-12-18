//
//  OCSyncRecordActivity.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.01.19.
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

#import "OCSyncRecordActivity.h"
#import "OCSyncAction.h"
#import "OCWaitConditionIssue.h"

@interface OCSyncRecord (WaitingForUser)

@property(readonly) BOOL waitingForUser;

@end

@implementation OCSyncRecord (WaitingForUser)

- (BOOL)waitingForUser
{
	if (_state == OCSyncRecordStateProcessing)
	{
		for (OCWaitCondition *waitCondition in self.waitConditions)
		{
			if ([waitCondition isKindOfClass:OCWaitConditionIssue.class])
			{
				return (YES);
			}
		}
	}

	return (NO);
}

- (NSString *)waitConditionDescription
{
	if (_waitConditions.firstObject.localizedDescription != nil)
	{
		return (_waitConditions.firstObject.localizedDescription);
	}

	return (nil);
}

@end

@implementation OCSyncRecordActivity

- (instancetype)initWithSyncRecord:(OCSyncRecord *)syncRecord identifier:(OCActivityIdentifier)identifier
{
	if ((self = [super initWithIdentifier:identifier]) != nil)
	{
		_recordID = syncRecord.recordID;
		_type = syncRecord.action.actionEventType;
		self.recordState = syncRecord.state;
		self.waitingForUser = syncRecord.waitingForUser;

		_ranking = syncRecord.recordID.integerValue;
		_progress = [syncRecord.progress resolveWith:nil];

		_localizedDescription = syncRecord.action.localizedDescription;
	}

	return (self);
}

- (void)setRecordState:(OCSyncRecordState)recordState
{
	if ((_recordState != recordState) || (_localizedStatusMessage == nil))
	{
		_recordState = recordState;

		[self _computeStateAndMessage];
	}
}

- (void)setWaitingForUser:(BOOL)waitingForUser
{
	if ((_waitingForUser != waitingForUser) || (_localizedStatusMessage == nil))
	{
		_waitingForUser = waitingForUser;

		[self _computeStateAndMessage];
	}
}

- (void)setWaitConditionDescription:(NSString *)waitConditionDescription
{
	if ((![_waitConditionDescription isEqual:waitConditionDescription]) || (_localizedStatusMessage == nil))
	{
		_waitConditionDescription = waitConditionDescription;

		[self _computeStateAndMessage];
	}
}

- (void)_computeStateAndMessage
{
	switch (_recordState)
	{
		case OCSyncRecordStatePending:
		case OCSyncRecordStateReady:
			self.state = OCActivityStatePending;
			self.localizedStatusMessage = (_waitConditionDescription != nil) ? _waitConditionDescription : OCLocalizedString(@"Pending",nil);
		break;

		case OCSyncRecordStateProcessing:
		case OCSyncRecordStateCompleted:
			if (self.waitingForUser)
			{
				self.state = OCActivityStatePaused;
				self.localizedStatusMessage = (_waitConditionDescription != nil) ? _waitConditionDescription : OCLocalizedString(@"Waiting for user",nil);
			}
			else
			{
				self.state = OCActivityStateRunning;
				self.localizedStatusMessage = OCLocalizedString(@"Running",nil);
			}
		break;

		case OCSyncRecordStateFailed:
			self.state = OCActivityStateFailed;
			self.localizedStatusMessage = OCLocalizedString(@"Failed",nil);
		break;
	}
}

@end

@implementation OCActivityUpdate (OCSyncRecord)

- (instancetype)withSyncRecord:(OCSyncRecord *)syncRecord
{
	_updatesByKeyPath[@"recordState"] = @(syncRecord.state);
	_updatesByKeyPath[@"waitingForUser"] = @(syncRecord.waitingForUser);
	_updatesByKeyPath[@"waitConditionDescription"] = (syncRecord.waitConditionDescription != nil) ? syncRecord.waitConditionDescription : NSNull.null;

	return (self);
}

@end

