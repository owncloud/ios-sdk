//
//  OCLocaleFilterVariables.m
//  OCLocaleFilterVariables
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

#import <UIKit/UIKit.h>

#import "OCLocaleFilterVariables.h"
#import "OCAppIdentity.h"
#import "UIDevice+ModelID.h"

@interface OCLocaleFilterVariables()
{
	NSMutableDictionary<NSString *, OCLocaleFilterVariableSource> *_sourcesByVariableName;
	NSMutableDictionary<NSString *, NSString *> *_valueByVariableName;
}

@end

@implementation OCLocaleFilterVariables

#pragma mark - Shared
+ (OCLocaleFilterVariables *)shared
{
	static dispatch_once_t onceToken;
	static OCLocaleFilterVariables *sharedInstance = nil;

	dispatch_once(&onceToken, ^{
		sharedInstance = [OCLocaleFilterVariables new];

		[sharedInstance setVariable:@"app.name" 	value:OCAppIdentity.sharedAppIdentity.appDisplayName];
		[sharedInstance setVariable:@"app.process" 	value:OCAppIdentity.sharedAppIdentity.appName];
		[sharedInstance setVariable:@"app.version" 	value:OCAppIdentity.sharedAppIdentity.appVersion];
		[sharedInstance setVariable:@"app.build" 	value:OCAppIdentity.sharedAppIdentity.appBuildNumber];

		[sharedInstance setVariable:@"device.model" 	value:UIDevice.currentDevice.model];
		[sharedInstance setVariable:@"device.model-id" 	value:UIDevice.currentDevice.ocModelIdentifier];
		[sharedInstance setVariable:@"os.name"  	value:UIDevice.currentDevice.systemName];
		[sharedInstance setVariable:@"os.version"  	value:UIDevice.currentDevice.systemVersion];
	});

	return (sharedInstance);
}

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_sourcesByVariableName = [NSMutableDictionary new];
	}

	return (self);
}

- (void)setVariable:(NSString *)variableName value:(NSString *)value
{
	variableName = [[NSString alloc] initWithFormat:@"{{%@}}", variableName];

	if ((value != nil) && (_valueByVariableName == nil))
	{
		_valueByVariableName = [NSMutableDictionary new];
	}

	_valueByVariableName[variableName] = value;

	if (_valueByVariableName.count == 0)
	{
		_valueByVariableName = nil;
	}
}

- (void)setVariable:(NSString *)variableName source:(OCLocaleFilterVariableSource)source
{
	variableName = [[NSString alloc] initWithFormat:@"{{%@}}", variableName];

	if ((source != nil) && (_sourcesByVariableName == nil))
	{
		_sourcesByVariableName = [NSMutableDictionary new];
	}

	_sourcesByVariableName[variableName] = [source copy];

	if (_sourcesByVariableName.count == 0)
	{
		_sourcesByVariableName = nil;
	}
}

- (NSString *)applyToLocalizedString:(NSString *)localizedString withOriginalString:(NSString *)originalString options:(OCLocaleOptions)options
{
	if (_valueByVariableName != nil)
	{
		for (NSString *variableName in _valueByVariableName)
		{
			localizedString = [localizedString stringByReplacingOccurrencesOfString:variableName withString:_valueByVariableName[variableName]];
		}
	}

	if (_sourcesByVariableName != nil)
	{
		for (NSString *variableName in _sourcesByVariableName)
		{
			NSRange range;

			do {
				range = [localizedString rangeOfString:variableName];

				if (range.location != NSNotFound)
				{
					OCLocaleFilterVariableSource source = _sourcesByVariableName[variableName];
					NSString *computedReplacement;

					if ((computedReplacement = source()) != nil)
					{
						localizedString = [localizedString stringByReplacingCharactersInRange:range withString:computedReplacement];
					}
					else
					{
						// Avoid infinite while-loop
						break;
					}
				}
			} while(range.location != NSNotFound);
		}
	}

	NSDictionary<NSString *, NSString *> *customValuesByVariables = nil;

	if ((customValuesByVariables = options[OCLocaleOptionKeyVariables]) != nil) {
		for (NSString *variableName in customValuesByVariables) {
			localizedString = [localizedString stringByReplacingOccurrencesOfString:[NSString stringWithFormat:@"{{%@}}", variableName] withString:customValuesByVariables[variableName]];
		}
	}

	return (localizedString);
}

@end

OCLocaleOptionKey OCLocaleOptionKeyVariables = @"variables";
