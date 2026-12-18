//
//  OCClassSettingsFlatSourceManagedConfiguration.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 22.03.18.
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

#import "OCClassSettingsFlatSourceManagedConfiguration.h"
#import "NSDictionary+OCExpand.h"

@implementation OCClassSettingsFlatSourceManagedConfiguration

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		// As per https://developer.apple.com/business/documentation/MDM-Protocol-Reference.pdf (page 70), NSUserDefaultsDidChangeNotification is posted
		// when MDMs push new settings
		[NSNotificationCenter.defaultCenter addObserver:self selector:@selector(_userDefaultsChanged:) name:NSUserDefaultsDidChangeNotification object:nil];

		// Keep record of the initial settings
		_lastSettings = [self rawSettingsDictionary];
	}

	return (self);
}

- (void)dealloc
{
	[NSNotificationCenter.defaultCenter removeObserver:self name:NSUserDefaultsDidChangeNotification object:nil];
}

- (void)_userDefaultsChanged:(NSNotification *)notification
{
	NSDictionary *settings = [self rawSettingsDictionary];

	if (![settings isEqual:_lastSettings] && (settings != _lastSettings))
	{
		_lastSettings = settings;

		[NSNotificationCenter.defaultCenter postNotificationName:OCClassSettingsChangedNotification object:nil];
		[NSNotificationCenter.defaultCenter postNotificationName:OCClassSettingsManagedSettingsChanged object:nil];
	}
}

- (OCClassSettingsSourceIdentifier)settingsSourceIdentifier
{
	return (OCClassSettingsSourceIdentifierManaged);
}

- (NSDictionary <OCClassSettingsFlatIdentifier, id> *)flatSettingsDictionary
{
	return ([[self rawSettingsDictionary] expandedDictionary]);
}

- (NSDictionary <OCClassSettingsFlatIdentifier, id> *)rawSettingsDictionary
{
	return ([[NSUserDefaults standardUserDefaults] dictionaryForKey:@"com.apple.configuration.managed"]);
}

@end

OCClassSettingsSourceIdentifier OCClassSettingsSourceIdentifierManaged = @"managed";
NSNotificationName OCClassSettingsManagedSettingsChanged = @"OCClassSettingsManagedSettingsChanged";
