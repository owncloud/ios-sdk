//
//  OCExtension+HostSimulation.m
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

#import "OCExtension+HostSimulation.h"
#import "OCHostSimulatorManager.h"

@implementation OCExtension (HostSimulation)

+ (instancetype)hostSimulationExtensionWithIdentifier:(OCHostSimulationIdentifier)identifier locations:(NSArray <OCExtensionLocationIdentifier> *)locationIdentifiers metadata:(nullable OCExtensionMetadata)metadata provider:(id<OCConnectionHostSimulator> _Nullable(^)(OCExtension *extension, OCExtensionContext *context, NSError * _Nullable * _Nullable error))provider

{
	OCExtension *extension = [[OCExtension alloc] initWithIdentifier:identifier type:OCExtensionTypeHostSimulator locations:locationIdentifiers features:nil objectProvider:provider customMatcher:nil];

	extension.extensionMetadata = metadata;

	return (extension);
}

@end
