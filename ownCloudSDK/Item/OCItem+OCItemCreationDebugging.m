//
//  OCItem+OCItemCreationDebugging.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.09.18.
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

#import "OCItem+OCItemCreationDebugging.h"

static BOOL sCreationHistoryEnabled = NO;

@implementation OCItem (OCItemCreationDebugging)

+ (BOOL)creationHistoryEnabled
{
	return (sCreationHistoryEnabled);
}

+ (void)setCreationHistoryEnabled:(BOOL)enabled
{
	sCreationHistoryEnabled = enabled;
}

#pragma mark - Capture call stack
- (void)_captureCallstack
{
	if (sCreationHistoryEnabled)
	{
		_creationHistory = [[[NSDate date] description] stringByAppendingFormat:@" call stack:\n%@", [[NSThread callStackSymbols] componentsJoinedByString:[NSString stringWithFormat:@"\n"]]];
	}
}

- (NSString *)creationHistory
{
	return (_creationHistory);
}

@end
