//
//  OCPasswordPolicy+Default.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 07.02.24.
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

#import "OCPasswordPolicy+Default.h"
#import "OCPasswordPolicyRule+StandardRules.h"

@implementation OCPasswordPolicy (Default)

+ (OCPasswordPolicy *)defaultPolicy
{
	return ([[OCPasswordPolicy alloc] initWithRules:@[
		// Defaults as per https://github.com/owncloud/web/blob/master/packages/web-pkg/src/services/passwordPolicy/passwordPolicy.ts#L51
		[OCPasswordPolicyRule characterCountMinimum:@(12) maximum:nil],
		[OCPasswordPolicyRule lowercaseCharactersMinimum:@(2) maximum:nil],
		[OCPasswordPolicyRule uppercaseCharactersMinimum:@(2) maximum:nil],
		[OCPasswordPolicyRule digitsMinimum:@(2) maximum:nil],
		[OCPasswordPolicyRule specialCharacters:@"!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~" minimum:@(2)], // special characters as per https://owasp.org/www-community/password-special-characters (minus space, because that can lead to issues, especially if it is at the end)

		OCPasswordPolicyRuleByteLength.defaultRule
	]]);
}

@end
