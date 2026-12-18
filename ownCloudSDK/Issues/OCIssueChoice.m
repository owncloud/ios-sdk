//
//  OCIssueChoice.m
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

#import "OCIssueChoice.h"
#import "OCMacros.h"

@implementation OCIssueChoice

+ (instancetype)choiceWithType:(OCIssueChoiceType)type identifier:(NSString *)identifier label:(NSString *)label userInfo:(id<NSObject>)userInfo handler:(OCIssueChoiceHandler)handler
{
	OCIssueChoice *choice = [OCIssueChoice new];

	if (label == nil)
	{
		switch (type)
		{
			case OCIssueChoiceTypeCancel:
				label = OCLocalizedString(@"Cancel", @"");
			break;

			case OCIssueChoiceTypeDefault:
				label = OCLocalizedString(@"OK", @"");
			break;

			case OCIssueChoiceTypeDestructive:
				label = OCLocalizedString(@"Proceed", @"");
			break;

			case OCIssueChoiceTypeRegular:
			break;
		}
	}

	choice.type = type;
	choice.identifier = identifier;
	choice.label = label;
	choice.userInfo = userInfo;
	choice.choiceHandler = handler;

	return (choice);
}

+ (instancetype)choiceWithType:(OCIssueChoiceType)type label:(NSString *)label handler:(OCIssueChoiceHandler)handler;
{
	return ([self choiceWithType:type identifier:nil label:label userInfo:nil handler:handler]);
}

@end
