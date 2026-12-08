//
//  OCConnection+ProgressReporting.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 26.06.24.
//  Copyright © 2024 ownCloud GmbH. All rights reserved.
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
#import "NSProgress+OCExtensions.h"

@implementation OCConnection (ProgressReporting)

- (NSProgress *)progressForActionTrackingID:(OCActionTrackingID)trackingID provider:(nullable NSProgress *(^)(NSProgress *progress))progressProvider
{
	if (trackingID == nil) {
		return (nil);
	}

	NSProgress *progress = nil;

	@synchronized(_progressByActionTrackingID)
	{
		if ((progress = _progressByActionTrackingID[trackingID]) == nil)
		{
			progress = NSProgress.indeterminateProgress;

			if (progressProvider != nil)
			{
				progress = progressProvider(progress);
			}

			if (progress != nil)
			{
				_progressByActionTrackingID[trackingID] = progress;
			}
		}
	}

	return (progress);
}

- (void)finishActionWithTrackingID:(OCActionTrackingID)trackingID
{
	if (trackingID == nil) {
		return;
	}

	@synchronized(_progressByActionTrackingID)
	{
		_progressByActionTrackingID[trackingID] = nil;
	}
}

@end
