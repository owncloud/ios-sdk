//
//  OCClassSettingsFlatSource.m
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

#import "OCClassSettingsFlatSource.h"

@implementation OCClassSettingsFlatSource

- (OCClassSettingsSourceIdentifier)settingsSourceIdentifier
{
	return (@"flat");
}

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		[self parseFlatSettingsDictionary];
	}

	return (self);
}

- (void)parseFlatSettingsDictionary
{
	NSDictionary<NSString *, id> *flatSettingsDict;

	_settingsByKeyByIdentifier = nil;

	if ((flatSettingsDict = [self flatSettingsDictionary]) != nil)
	{
		[flatSettingsDict enumerateKeysAndObjectsUsingBlock:^(NSString *combinedKey, id value, BOOL * _Nonnull stop) {
			NSRange dotRange = [combinedKey rangeOfString:@"."];

			if (dotRange.location != NSNotFound)
			{
				NSString *identifier = [combinedKey substringToIndex:dotRange.location];
				NSString *key = [combinedKey substringFromIndex:dotRange.location+1];

				if ((identifier != nil) && (key != nil))
				{
					if (self->_settingsByKeyByIdentifier == nil) { self->_settingsByKeyByIdentifier = [NSMutableDictionary new]; }
					if (self->_settingsByKeyByIdentifier[identifier] == nil) { self->_settingsByKeyByIdentifier[identifier] = [NSMutableDictionary new]; }

					self->_settingsByKeyByIdentifier[identifier][key] = value;
				}
			}
		}];
	}
}

- (nullable NSDictionary<OCClassSettingsFlatIdentifier, id> *)flatSettingsDictionary
{
	return(@{});
}

- (NSDictionary<NSString *,id> *)settingsForIdentifier:(OCClassSettingsIdentifier)identifier
{
	if (identifier != nil)
	{
		return (_settingsByKeyByIdentifier[identifier]);
	}

	return (nil);
}

@end
