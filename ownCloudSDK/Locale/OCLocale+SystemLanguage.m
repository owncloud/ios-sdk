//
//  OCLocale+SystemLanguage.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 20.10.22.
//  Copyright © 2022 ownCloud GmbH. All rights reserved.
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

#import "OCLocale+SystemLanguage.h"

@implementation OCLocale (SystemLanguage)

#pragma mark - Locale
- (NSString *)acceptLanguageString
{
	NSArray <NSString *> *preferredLocalizations = [NSBundle preferredLocalizationsFromArray:NSBundle.mainBundle.localizations forPreferences:nil];

	if (preferredLocalizations.count > 0)
	{
		NSString *acceptLanguage;
		NSMutableArray<NSString *> *iso6391Languages = [NSMutableArray new];

		for (NSString *preferredLocalization in preferredLocalizations)
		{
			if (preferredLocalization.length > 2)
			{
				// Ensure that codes are formatted correctly (f.ex. en-US rather than en_US)
				[iso6391Languages addObject:[preferredLocalization stringByReplacingOccurrencesOfString:@"_" withString:@"-"]];
			}
			else
			{
				[iso6391Languages addObject:preferredLocalization];
			}
		}

		if ((acceptLanguage = [iso6391Languages componentsJoinedByString:@","].lowercaseString) != nil)
		{
			return (acceptLanguage);
		}
	}

	return (nil);
}

- (NSString *)primaryUserLanguage
{
	return ([NSBundle preferredLocalizationsFromArray:[[NSBundle mainBundle] localizations] forPreferences:nil].firstObject.lowercaseString);
}

@end
