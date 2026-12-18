//
//  OCCore+MessageResponseHandler.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 25.03.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

#import "OCCore+MessageResponseHandler.h"
#import "OCCore+SyncEngine.h"
#import "OCMessage.h"

@implementation OCCore (MessageResponseHandler)

- (BOOL)handleResponseToMessage:(nonnull OCMessage *)message
{
	if ([message.bookmarkUUID isEqual:self.bookmark.uuid]) // Handle only message related to this core
	{
		if ((message.syncIssue != nil) && (message.pickedChoice != nil)) // Handle only sync issues where a choice was made
		{
			[self resolveSyncIssue:message.syncIssue withChoice:(OCSyncIssueChoice *)message.pickedChoice userInfo:message.syncIssue.routingInfo completionHandler:nil]; // Resolve issue with choice

			return (YES); // Message was handled, can now be removed
		}
	}

	return (NO); // Message was not handled
}

@end
