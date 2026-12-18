//
//  OCClassSettingsFlatSourcePropertyList.m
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

#import "OCLogger.h"
#import "OCClassSettingsFlatSourcePropertyList.h"

@interface OCClassSettingsFlatSourcePropertyList ()
{
	NSDictionary<NSString *, id> *_flatSettingsDictionary;
	OCClassSettingsSourceIdentifier _sourceIdentifier;
}

@end

@implementation OCClassSettingsFlatSourcePropertyList

- (OCClassSettingsSourceIdentifier)settingsSourceIdentifier
{
	return (_sourceIdentifier);
}

- (instancetype)initWithURL:(NSURL *)propertyListURL
{
	if ((self = [super init]) != nil)
	{
		NSError *error = nil;

		_sourceIdentifier = [@"plist:" stringByAppendingString:propertyListURL.lastPathComponent];

		if ((_flatSettingsDictionary = [NSPropertyListSerialization propertyListWithData:[NSData dataWithContentsOfURL:propertyListURL] options:0 format:NULL error:&error]) == nil)
		{
			OCLogError(@"Error reading %@: %@", propertyListURL, OCLogPrivate(error));
		}
		else
		{
			if (![_flatSettingsDictionary isKindOfClass:[NSDictionary class]])
			{
				OCLogError(@"Error in %@: root object is not a dictionary: %@", propertyListURL, OCLogPrivate(_flatSettingsDictionary));

				_flatSettingsDictionary = nil;
			}
		}

		[self parseFlatSettingsDictionary];
	}

	return (self);
}

- (NSDictionary<OCClassSettingsFlatIdentifier,id> *)flatSettingsDictionary
{
	return (_flatSettingsDictionary);
}

@end
