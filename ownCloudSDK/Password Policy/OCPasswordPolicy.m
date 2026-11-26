//
//  OCPasswordPolicy.m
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

#import "OCPasswordPolicy.h"
#import "OCPasswordPolicyRule.h"
#import "OCPasswordPolicyReport.h"

@implementation OCPasswordPolicy

- (instancetype)initWithRules:(NSArray<OCPasswordPolicyRule *> *)rules
{
	if ((self = [super init]) != nil)
	{
		self.rules = rules;
	}

	return (self);
}

- (OCPasswordPolicyReport *)validate:(NSString *)password
{
	OCPasswordPolicyReport *report = [OCPasswordPolicyReport new];

	// Validate password against all rules of the policy and generate a new report
	for (OCPasswordPolicyRule *rule in _rules)
	{
		[report addRule:rule result:[rule validate:password]];
	}

	return (report);
}

@end
