//
//  OCHostSimulatorManager.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 12.10.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

#import "OCHostSimulatorManager.h"
#import "OCExtension.h"
#import "OCExtension+HostSimulation.h"
#import "OCExtensionManager.h"
#import "OCMacros.h"

@interface OCHostSimulatorManager ()
{
	NSMapTable <id, id<OCConnectionHostSimulator>> *_hostSimulatorsByOwner;
}
@end

@implementation OCHostSimulatorManager

+ (OCHostSimulatorManager *)sharedManager
{
	static dispatch_once_t onceToken;
	static OCHostSimulatorManager *sharedManager;

	dispatch_once(&onceToken, ^{
		sharedManager = [OCHostSimulatorManager new];
	});

	return (sharedManager);
}

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_hostSimulatorsByOwner = [NSMapTable weakToStrongObjectsMapTable];
	}

	return (self);
}

- (NSArray<OCHostSimulationIdentifier> *)activeSimulations
{
	return (OCTypedCast([self classSettingForOCClassSettingsKey:OCClassSettingsKeyHostSimulatorActiveSimulations], NSArray));
}

- (BOOL)isHostSimulatorEnabledFromExtension:(OCExtension *)extension
{
	return ([self.activeSimulations containsObject:extension.identifier]);
}

- (nullable id<OCConnectionHostSimulator>)hostSimulatorForLocation:(OCExtensionLocationIdentifier)locationIdentifier for:(nullable id)owner
{
	id<OCConnectionHostSimulator> hostSimulator;

	if ((hostSimulator = [_hostSimulatorsByOwner objectForKey:owner]) == nil)
	{
		NSError *error = nil;
		NSArray<OCExtensionMatch *> *matches;
		OCExtensionContext *context = [OCExtensionContext contextWithLocation:[OCExtensionLocation locationOfType:OCExtensionTypeHostSimulator identifier:locationIdentifier] requirements:nil preferences:nil];
		NSArray<OCHostSimulationIdentifier> *activeSimulations = [self activeSimulations];

		if ((matches = [OCExtensionManager.sharedExtensionManager provideExtensionsForContext:context error:&error]) != nil)
		{
			for (OCExtensionMatch *match in matches)
			{
				if ([activeSimulations containsObject:match.extension.identifier])
				{
					if ((hostSimulator = [match.extension provideObjectForContext:context]) != nil)
					{
						break;
					}
				}
			}
		}

		[_hostSimulatorsByOwner setObject:hostSimulator forKey:owner];
	}

	return (hostSimulator);
}

+ (OCClassSettingsIdentifier)classSettingsIdentifier
{
	return (OCClassSettingsIdentifierHostSimulatorManager);
}

+ (nullable NSDictionary<OCClassSettingsKey,id> *)defaultSettingsForIdentifier:(nonnull OCClassSettingsIdentifier)identifier
{
	return (@{
		OCClassSettingsKeyHostSimulatorActiveSimulations : @[]
	});
}

+ (BOOL)classSettingsMetadataHasDynamicContentForKey:(OCClassSettingsKey)key
{
	return ([key isEqual:OCClassSettingsKeyHostSimulatorActiveSimulations]);
}

+ (OCClassSettingsMetadataCollection)classSettingsMetadata
{
	OCExtensionContext *context = [OCExtensionContext contextWithLocation:[OCExtensionLocation locationOfType:OCExtensionTypeHostSimulator identifier:nil] requirements:nil preferences:nil];
	NSMutableDictionary<OCHostSimulationIdentifier, NSString *> *hostSimulations = [NSMutableDictionary new];
	NSError *error;
	NSArray<OCExtensionMatch *> *matches;

	if ((matches = [OCExtensionManager.sharedExtensionManager provideExtensionsForContext:context error:&error]) != nil)
	{
		for (OCExtensionMatch *match in matches)
		{
			OCExtension *simulationExtension = match.extension;
			OCExtensionMetadata metadata = simulationExtension.extensionMetadata;

			NSString *description = metadata[OCExtensionMetadataKeyName];

			if (metadata[OCExtensionMetadataKeyDescription] != nil)
			{
				if (description == nil)
				{
					description = metadata[OCExtensionMetadataKeyDescription];
				}
				else
				{
					description = [description stringByAppendingFormat:@". %@", metadata[OCExtensionMetadataKeyDescription]];
				}
			}

			hostSimulations[simulationExtension.identifier] = (description != nil) ? description : @"";
		}
	}

	return (@{
		// Connection
		OCClassSettingsKeyHostSimulatorActiveSimulations : @{
			OCClassSettingsMetadataKeyType 		 : OCClassSettingsMetadataTypeStringArray,
			OCClassSettingsMetadataKeyDescription 	 : @"Active Host simulation extensions.",
			OCClassSettingsMetadataKeyStatus	 : OCClassSettingsKeyStatusDebugOnly,
			OCClassSettingsMetadataKeyCategory	 : @"Connection",
			OCClassSettingsMetadataKeyPossibleValues : hostSimulations
		}
	});
}

@end

OCExtensionType OCExtensionTypeHostSimulator = @"host-simulator";

OCExtensionLocationIdentifier OCExtensionLocationIdentifierAllCores = @"all-cores";
OCExtensionLocationIdentifier OCExtensionLocationIdentifierAccountSetup = @"account-setup";

OCClassSettingsIdentifier OCClassSettingsIdentifierHostSimulatorManager = @"host-simulator";
OCClassSettingsKey OCClassSettingsKeyHostSimulatorActiveSimulations = @"active-simulations";

