//
//  OCPasswordPolicyReport.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 06.02.24.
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

#import "OCPasswordPolicyReport.h"
#import "OCPasswordPolicyRule.h"

@implementation OCPasswordPolicyReport
{
	NSMutableArray<OCPasswordPolicyRule *> *_rules;
	NSMapTable<OCPasswordPolicyRule *, NSString *> *_resultByRule;
}

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_rules = [NSMutableArray new];
		_resultByRule = [NSMapTable weakToStrongObjectsMapTable];
	}

	return (self);
}

- (NSArray<OCPasswordPolicyRule *> *)rules
{
	return (_rules);
}

- (void)addRule:(OCPasswordPolicyRule *)rule result:(NSString *)result
{
	[_rules addObject:rule];
	[_resultByRule setObject:result forKey:rule];
}

- (BOOL)passedValidationForRule:(OCPasswordPolicyRule *)rule
{
	return ([self resultForRule:rule] == nil);
}

- (NSString *)resultForRule:(OCPasswordPolicyRule *)rule
{
	return ([_resultByRule objectForKey:rule]);
}

- (BOOL)passedValidation
{
	return (_resultByRule.count == 0);
}

@end
