//
//  OCHostSimulatorManager.h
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

#import <Foundation/Foundation.h>
#import "OCClassSettings.h"
#import "OCExtensionTypes.h"
#import "OCHostSimulator.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCHostSimulatorManager : NSObject <OCClassSettingsSupport>

@property(class,readonly,nonatomic) OCHostSimulatorManager *sharedManager;

- (nullable id<OCConnectionHostSimulator>)hostSimulatorForLocation:(OCExtensionLocationIdentifier)locationIdentifier for:(nullable id)owner;

@end

extern OCExtensionType OCExtensionTypeHostSimulator;

extern OCExtensionLocationIdentifier OCExtensionLocationIdentifierAllCores;
extern OCExtensionLocationIdentifier OCExtensionLocationIdentifierAccountSetup;

extern OCClassSettingsIdentifier OCClassSettingsIdentifierHostSimulatorManager;
extern OCClassSettingsKey OCClassSettingsKeyHostSimulatorActiveSimulations;

NS_ASSUME_NONNULL_END
