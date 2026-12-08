//
//  OCCancelAction.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 18.03.21.
//  Copyright © 2021 ownCloud GmbH. All rights reserved.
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

#import "OCCancelAction.h"

@implementation OCCancelAction

- (void)setHandler:(OCCancelActionHandler)handler
{
	@synchronized(self)
	{
		_handler = [handler copy];
	}

	if (_cancelled)
	{
		[self cancel];
	}
}

- (BOOL)cancel
{
	BOOL didCancel = NO;

	@synchronized(self)
	{
		if (!_cancelled)
		{
			_cancelled = YES;
		}

		if (_handler != nil)
		{
			didCancel = _handler();
			_handler = nil;
		}
	}

	return (didCancel);
}

@end
