//
//  OCPasswordPolicyRule+StandardRules.m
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

#import "OCPasswordPolicyRule+StandardRules.h"
#import "OCPasswordPolicyRuleCharacters.h"
#import "OCMacros.h"

@implementation OCPasswordPolicyRule (StandardRules)

+ (nullable OCPasswordPolicyRule *)characterCountMinimum:(nullable NSNumber *)minimum maximum:(nullable NSNumber *)maximum
{
	if ((minimum != nil) || (maximum != nil))
	{
		return ([[OCPasswordPolicyRuleCharacters alloc] initWithCharacters:nil characterSet:nil minimumCount:minimum maximumCount:maximum localizedDescription:nil localizedName:OCLocalizedString(@"characters",nil)]);
	}

	return (nil);
}

+ (nullable OCPasswordPolicyRule *)lowercaseCharactersMinimum:(nullable NSNumber *)minimum maximum:(nullable NSNumber *)maximum
{
	if ((minimum != nil) || (maximum != nil))
	{
		return ([[OCPasswordPolicyRuleCharacters alloc] initWithCharacters:@"abcdefghijklmnopqrstuvwxyz" characterSet:NSCharacterSet.lowercaseLetterCharacterSet minimumCount:minimum maximumCount:maximum localizedDescription:nil localizedName:OCLocalizedString(@"lower-case characters",nil)]);
	}

	return (nil);
}

+ (nullable OCPasswordPolicyRule *)uppercaseCharactersMinimum:(nullable NSNumber *)minimum maximum:(nullable NSNumber *)maximum
{
	if ((minimum != nil) || (maximum != nil))
	{
		return ([[OCPasswordPolicyRuleCharacters alloc] initWithCharacters:@"ABCDEFGHIJKLMNOPQRSTUVWXYZ" characterSet:NSCharacterSet.uppercaseLetterCharacterSet minimumCount:minimum maximumCount:maximum localizedDescription:nil localizedName:OCLocalizedString(@"upper-case characters",nil)]);
	}

	return (nil);
}

+ (nullable OCPasswordPolicyRule *)digitsMinimum:(nullable NSNumber *)minimum maximum:(nullable NSNumber *)maximum
{
	if ((minimum != nil) || (maximum != nil))
	{
		return ([[OCPasswordPolicyRuleCharacters alloc] initWithCharacters:@"1234567890" characterSet:NSCharacterSet.decimalDigitCharacterSet minimumCount:minimum maximumCount:maximum localizedDescription:nil localizedName:OCLocalizedString(@"digits",nil)]);
	}

	return (nil);
}

+ (nullable OCPasswordPolicyRule *)specialCharacters:(NSString *)specialCharacters minimum:(NSNumber *)minimum
{
	if ((minimum != nil) && (specialCharacters != nil))
	{
		return ([[OCPasswordPolicyRuleCharacters alloc] initWithCharacters:specialCharacters characterSet:nil minimumCount:minimum maximumCount:nil localizedDescription:OCLocalizedFormat(@"At least {{min}} special characters: {{specialCharacters}}", (@{
			@"min" : minimum.stringValue,
			@"specialCharacters" : specialCharacters
		})) localizedName:OCLocalizedString(@"special characters",nil)]);
	}

	return (nil);
}

@end
