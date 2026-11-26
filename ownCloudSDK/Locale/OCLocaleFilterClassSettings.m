//
//  OCLocaleFilterClassSettings.m
//  OCLocaleFilterClassSettings
//
//  Created by Felix Schwarz on 16.10.21.
//  Copyright © 2021 ownCloud GmbH. All rights reserved.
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

#import "OCLocaleFilterClassSettings.h"

@interface OCLocaleFilterClassSettings ()
{
	NSDictionary<NSString *, NSString *> *_overrides;
}
@end

@implementation OCLocaleFilterClassSettings

#pragma mark - Class settings
+ (OCClassSettingsIdentifier)classSettingsIdentifier
{
	return (@"locale");
}

+ (NSDictionary<OCClassSettingsKey, id> *)defaultSettingsForIdentifier:(OCClassSettingsIdentifier)identifier
{
	return (@{
		OCClassSettingsKeyLocaleOverrides : @{ }
	});
}

+ (OCClassSettingsMetadataCollection)classSettingsMetadata
{
	return (@{
		OCClassSettingsKeyLocaleOverrides : @{
			OCClassSettingsMetadataKeyType 		: OCClassSettingsMetadataTypeDictionary,
			OCClassSettingsMetadataKeyLabel 	: @"Localization Overrides",
			OCClassSettingsMetadataKeyDescription 	: @"Dictionary with localization overrides where the key is the English string whose localization should be overridden, and the value is a dictionary where the keys are the language codes (f.ex. \"en\", \"de\") and the values the translations to use.",
			OCClassSettingsMetadataKeyStatus	: OCClassSettingsKeyStatusAdvanced,
			OCClassSettingsMetadataKeyCategory	: @"Localization"
		},
	});
}

#pragma mark - Shared
+ (OCLocaleFilterClassSettings *)shared
{
	static dispatch_once_t onceToken;
	static OCLocaleFilterClassSettings *sharedInstance = nil;

	dispatch_once(&onceToken, ^{
		sharedInstance = [OCLocaleFilterClassSettings new];
		[sharedInstance pullFromClassSettings];
	});

	return (sharedInstance);
}

- (void)pullFromClassSettings
{
	NSDictionary<NSString *,NSDictionary<NSString *, NSString *> *> *overrides = [self classSettingForOCClassSettingsKey:OCClassSettingsKeyLocaleOverrides];
	NSMutableDictionary<NSString *, NSString *> *computedOverrides = [NSMutableDictionary new];

	[overrides enumerateKeysAndObjectsUsingBlock:^(NSString * _Nonnull localizeString, NSDictionary<NSString *,NSString *> * _Nonnull translations, BOOL * _Nonnull stop) {
		NSString *preferredLanguage;
		NSString *translation = nil;

		if ((preferredLanguage = [NSBundle preferredLocalizationsFromArray:translations.allKeys].firstObject) != nil) {
			translation = translations[preferredLanguage];
		};

		if (translation == nil) {
			translation = localizeString;
		}

		computedOverrides[localizeString] = translation;
	}];

	_overrides = computedOverrides;
}

- (NSString *)applyToLocalizedString:(NSString *)localizedString withOriginalString:(NSString *)originalString options:(OCLocaleOptions)options
{
	if (originalString != nil)
	{
		NSString *returnString = nil;

		if ((returnString = _overrides[originalString]) != nil)
		{
			return (returnString);
		}
	}

	return (localizedString);
}

@end

OCClassSettingsKey OCClassSettingsKeyLocaleOverrides = @"overrides";
