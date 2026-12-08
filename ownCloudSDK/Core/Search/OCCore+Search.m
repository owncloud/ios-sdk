//
//  OCCore+Search.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 31.10.24.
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

#import "OCCore+Search.h"
#import "OCConnection.h"
#import "NSError+OCError.h"

@implementation OCCore (Search)

- (nullable OCSearchResult *)searchFilesWithPattern:(NSString *)pattern limit:(nullable NSNumber *)limit options:(nullable NSDictionary<OCConnectionOptionKey,id> *)options
{
	OCSearchResult *searchResult = [[OCSearchResult alloc] initWithKQLQuery:pattern core:self];

	if (self.connectionStatus != OCCoreConnectionStatusOnline)
	{
		searchResult.error = OCError(OCErrorNotAvailableOffline);
	}
	else
	{
		OCProgress *progress = [self.connection searchFilesWithPattern:pattern limit:limit options:options resultTarget:[OCEventTarget eventTargetWithEphermalEventHandlerBlock:^(OCEvent * _Nonnull event, id  _Nonnull sender) {
			[searchResult _handleResultEvent:event];
		} userInfo:nil ephermalUserInfo:nil]];

		searchResult.progress = progress;
	}

	return (searchResult);
}

@end
