//
//  OCClassSettingsFlatSourcePostBuild.h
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

#import <ownCloudSDK/ownCloudSDK.h>

NS_ASSUME_NONNULL_BEGIN

@interface OCClassSettingsFlatSourcePostBuild : OCClassSettingsFlatSource <OCClassSettingsSupport>

@property(class,nonatomic,readonly) OCClassSettingsFlatSourcePostBuild *sharedPostBuildSettings;

- (nullable NSError *)setValue:(nullable id)value forFlatIdentifier:(OCClassSettingsFlatIdentifier)flatID;
- (nullable id)valueForFlatIdentifier:(OCClassSettingsFlatIdentifier)flatID;

- (nullable NSError *)clear;

@end

extern OCClassSettingsSourceIdentifier OCClassSettingsSourceIdentifierPostBuild;

extern OCClassSettingsIdentifier OCClassSettingsIdentifierPostBuildSettings;
extern OCClassSettingsKey OCClassSettingsKeyPostBuildAllowedSettings;

NS_ASSUME_NONNULL_END
