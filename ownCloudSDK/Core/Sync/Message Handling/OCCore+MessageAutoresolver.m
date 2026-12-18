//
//  OCCore+MessageAutoresolver.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.03.20.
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

#import "OCCore+MessageAutoresolver.h"
#import "NSError+OCError.h"
#import "OCMessage.h"
#import "OCLogger.h"

@implementation OCCore (MessageAutoresolver)

- (BOOL)autoresolveMessage:(nonnull OCMessage *)message
{
	OCSyncIssue *syncIssue;

	if ([message.bookmarkUUID isEqual:_bookmark.uuid])
	{
		NSDate *authenticationValidationDate = self.bookmark.authenticationValidationDate;

		if ((syncIssue = message.syncIssue) != nil)
		{
			for (OCSyncIssueChoice *choice in syncIssue.choices)
			{
				NSError *autochoiceError;

				if ((autochoiceError = choice.autoChoiceForError) != nil)
				{
					if ([autochoiceError isOCError])
					{
						switch (autochoiceError.code)
						{
							// Authorization
							case OCErrorAuthorizationFailed:
								if ((autochoiceError.errorDate != nil) && (authenticationValidationDate != nil) &&
								    ([autochoiceError.errorDate timeIntervalSinceDate:authenticationValidationDate] <= 0)) // Error predates last auth data update
								{
									OCLog(@"Autoresolving syncIssue predating (%@) last authentication validation (%@): picking %@ for %@", autochoiceError.errorDate, authenticationValidationDate, choice.identifier, syncIssue);

									message.pickedChoice = choice;
									return (YES);
								}
							break;
						}
					}
				}
			}
		}
	}

	return (NO);
}

@end
