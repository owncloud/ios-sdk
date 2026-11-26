//
//  OCCoreServerStatusSignalProvider.m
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

#import "OCCoreServerStatusSignalProvider.h"
#import "NSError+OCNetworkFailure.h"
#import "OCMacros.h"

@implementation OCCoreServerStatusSignalProvider

- (instancetype)init
{
	return ([super initWithSignal:OCCoreConnectionStatusSignalAvailable initialState:OCCoreConnectionStatusSignalStateTrue stateProvider:nil]);
}

- (void)dealloc
{
	[_statusPollTimer invalidate];
	_statusPollTimer = nil;
}

#pragma mark - Status poll timer
- (void)setStatusPollTimerActive:(BOOL)statusPollTimerActive
{
	dispatch_async(dispatch_get_main_queue(), ^{
		if (statusPollTimerActive != (self->_statusPollTimer != NULL))
		{
			if (statusPollTimerActive)
			{
				self->_statusPollTimer = [[NSTimer alloc] initWithFireDate:[NSDate dateWithTimeIntervalSinceNow:10] interval:10 target:self selector:@selector(_sendStatusPollRequest:) userInfo:nil repeats:YES];
				[[NSRunLoop currentRunLoop] addTimer:self->_statusPollTimer forMode:NSDefaultRunLoopMode];
			}
			else
			{
				[self->_statusPollTimer invalidate];
				self->_statusPollTimer = nil;
			}
		}
	});
}

- (void)_sendStatusPollRequest:(NSTimer *)timer
{
	[self.core.connection requestServerStatusWithCompletionHandler:^(NSError *error, OCHTTPRequest *request, NSDictionary<NSString *,id> *statusInfo) {
		if (error != nil)
		{
			if (error.isNetworkFailureError)
			{
				self.shortDescription = OCLocalizedString(@"Network unavailable",nil);
			}
			else if (error.userInfo[NSLocalizedDescriptionKey] != nil)
			{
				self.shortDescription = error.userInfo[NSLocalizedDescriptionKey];
			}
		}

		if ((error == nil) && (statusInfo != nil))
		{
			if ([OCConnection validateStatus:statusInfo] == OCConnectionStatusValidationResultOperational)
			{
				self.shortDescription = nil;
				self.state = OCCoreConnectionStatusSignalStateTrue;
				[self setStatusPollTimerActive:NO];
			}
		}
	}];
}

- (void)reportResponseIndicatingMaintenanceMode
{
	@synchronized(self)
	{
		self.state = OCCoreConnectionStatusSignalStateFalse;

		[self setStatusPollTimerActive:YES];
	}
}

- (void)reportConnectionRefusedError:(NSError *)error
{
	@synchronized(self)
	{
		if ([error.domain isEqual:OCHTTPStatusErrorDomain])
		{
			self.shortDescription = [NSString stringWithFormat:OCLocalizedString(@"Server returns status %ld",nil), (long)error.code];
		}
		else
		{
			self.shortDescription = (error.isNetworkFailureError ? OCLocalizedString(@"Network unavailable",nil) : ((error != nil) && (error.localizedDescription!=nil)) ? error.localizedDescription : OCLocalizedString(@"Connection refused",nil));
		}
		self.state = OCCoreConnectionStatusSignalStateFalse;

		[self setStatusPollTimerActive:YES];
	}
}

@end
