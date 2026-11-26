//
//  OCClassSettingsFlatSourcePostBuild.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 16.01.23.
//  Copyright © 2023 ownCloud GmbH. All rights reserved.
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

#import "OCClassSettingsFlatSourcePostBuild.h"
#import "OCLogger.h"

@implementation OCClassSettingsFlatSourcePostBuild

#pragma mark - Class Settings support
+ (OCClassSettingsIdentifier)classSettingsIdentifier
{
	return (OCClassSettingsIdentifierPostBuildSettings);
}

+ (NSDictionary<OCClassSettingsKey,id> *)defaultSettingsForIdentifier:(OCClassSettingsIdentifier)identifier
{
	return (@{
		OCClassSettingsKeyPostBuildAllowedSettings : @[ ]
	});
}

+ (OCClassSettingsFlatSourcePostBuild *)sharedPostBuildSettings
{
	static dispatch_once_t onceToken;
	static OCClassSettingsFlatSourcePostBuild *sharedSource;

	dispatch_once(&onceToken, ^{
		sharedSource = [OCClassSettingsFlatSourcePostBuild new];
	});

	return (sharedSource);
}

+ (OCClassSettingsMetadataCollection)classSettingsMetadata
{
	return (@{
		// Allowed Post Build Flat Identifiers
		OCClassSettingsKeyPostBuildAllowedSettings : @{
			OCClassSettingsMetadataKeyType 		: OCClassSettingsMetadataTypeStringArray,
			OCClassSettingsMetadataKeyDescription 	: @"List of settings (as flat identifiers) that are allowed to be changed post-build via the app's URL scheme. Including a value of \"*\" allows any setting to be changed. Defaults to an empty array (equalling not allowed). ",
			OCClassSettingsMetadataKeyStatus	: OCClassSettingsKeyStatusAdvanced,
			OCClassSettingsMetadataKeyCategory	: @"Security"
		},
	});
}

#pragma mark - File URL & loading
- (NSURL *)postBuildSettingsFileURL
{
	return ([OCAppIdentity.sharedAppIdentity.appGroupContainerURL URLByAppendingPathComponent:@"postBuildSettings.plist"]);
}

- (NSMutableDictionary<OCClassSettingsFlatIdentifier,id> *)_settingsDict
{
	NSError *error = nil;
	NSMutableDictionary<OCClassSettingsFlatIdentifier,id> *settingsDict = nil;

	settingsDict = (id) [[NSDictionary dictionaryWithContentsOfURL:self.postBuildSettingsFileURL error:&error] mutableCopy]; // Invoking this method on NSMutableDictionary still returns a NSDictionary here, but we need a NSMutableDictionary. Therefore using NSDictionary + mutableCopy to get a mutable copy

	if (settingsDict == nil)
	{
		settingsDict = [NSMutableDictionary new];
	}

	return (settingsDict);
}

#pragma mark - Access and modification
- (nullable id)valueForFlatIdentifier:(OCClassSettingsFlatIdentifier)flatID
{
	return ([[self _settingsDict] objectForKey:flatID]);
}

- (nullable NSError *)setValue:(nullable id)value forFlatIdentifier:(OCClassSettingsFlatIdentifier)flatID
{
	NSMutableDictionary<OCClassSettingsFlatIdentifier,id> *settingsDict = [self _settingsDict];
	NSError *error = nil;
	NSArray<OCClassSettingsFlatIdentifier> *allowedKeys = [self classSettingForOCClassSettingsKey:OCClassSettingsKeyPostBuildAllowedSettings];

	if ( (allowedKeys == nil) ||
	    ((allowedKeys != nil) && ![allowedKeys containsObject:flatID] && ![allowedKeys containsObject:@"*"])
	   )
	{
		OCTLogError(@[@"PostBuild"], @"Change not allowed: %@=%@", flatID, value);
		return(OCErrorWithDescription(OCErrorInternal, ([NSString stringWithFormat:@"%@ not allowed to be modified post-build.", flatID])));
	}

	settingsDict[flatID] = value;

	[settingsDict writeToURL:self.postBuildSettingsFileURL error:&error];

	if (error != nil)
	{
		OCTLogError(@[@"PostBuild"], @"Error saving %@=%@ to %@", flatID, value, self.postBuildSettingsFileURL);
	}
	else
	{
		OCTLog(@[@"PostBuild"], @"Saved %@=%@", flatID, value);
	}

	return (error);
}

- (nullable NSError *)clear
{
	NSError *error = nil;

	if (![NSFileManager.defaultManager removeItemAtURL:self.postBuildSettingsFileURL error:&error])
	{
		return (error);
	}

	return (nil);
}

#pragma mark - OCClassSettingsFlatSource subclassing
- (OCClassSettingsSourceIdentifier)settingsSourceIdentifier
{
	return (OCClassSettingsSourceIdentifierPostBuild);
}

- (nullable NSDictionary <OCClassSettingsFlatIdentifier, id> *)flatSettingsDictionary
{
	// Maybe this is not possible as we can't request a setting before the shared class settings instance isn't set up ?!

//	NSArray<OCClassSettingsFlatIdentifier> *allowedKeys;
//
//	if ((allowedKeys = [self classSettingForOCClassSettingsKey:OCClassSettingsKeyPostBuildAllowedSettings]) &&
//	    (allowedKeys.count > 0))
//	{
//		// Make sure only those settings are applied that are allowed at the time
//		return ([[self _settingsDict] dictionaryWithValuesForKeys:allowedKeys]);
//	}
//
//	return (nil);

	// Return full contents of post-build settings file
	return ([self _settingsDict]);
}

@end

OCClassSettingsSourceIdentifier OCClassSettingsSourceIdentifierPostBuild = @"pb";

OCClassSettingsIdentifier OCClassSettingsIdentifierPostBuildSettings = @"post-build";
OCClassSettingsKey OCClassSettingsKeyPostBuildAllowedSettings = @"allowed-settings";
