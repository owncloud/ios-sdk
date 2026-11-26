//
//  OCClassSettingsUserPreferences.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 30.07.19.
//  Copyright © 2019 ownCloud GmbH. All rights reserved.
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

#import "OCClassSettings.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSString* OCClassSettingsUserPreferencesMigrationIdentifier;
typedef NSNumber* OCClassSettingsUserPreferencesMigrationVersion;

@protocol OCClassSettingsUserPreferencesSupport

@optional
+ (BOOL)allowUserPreferenceForClassSettingsKey:(OCClassSettingsKey)key; //!< If implemented, preferences for the provided key are only allowed to be changed by the user if this method returns YES. If this method is not implemented, the decision hinges on the flags provided in metadata.

@end

@interface OCClassSettingsUserPreferences : NSObject <OCClassSettingsSource, OCClassSettingsSupport>

@property(class,readonly,nonatomic,strong) OCClassSettingsUserPreferences *sharedUserPreferences;

- (BOOL)setValue:(nullable id<NSSecureCoding>)value forClassSettingsKey:(OCClassSettingsKey)key ofClass:(Class<OCClassSettingsSupport>)theClass;
- (BOOL)userAllowedToSetKey:(OCClassSettingsKey)key ofClass:(Class<OCClassSettingsSupport>)theClass;

#pragma mark - Versioned migration of settings
+ (void)migrateWithIdentifier:(OCClassSettingsUserPreferencesMigrationIdentifier)identifier version:(OCClassSettingsUserPreferencesMigrationVersion)version silent:(BOOL)silent perform:(NSError * _Nullable (^)(OCClassSettingsUserPreferencesMigrationVersion _Nullable lastMigrationVersion))migration;

@end

@interface NSObject (OCClassSettingsUserPreferences)

+ (BOOL)userAllowedToSetPreferenceValueForClassSettingsKey:(OCClassSettingsKey)key;
- (BOOL)userAllowedToSetPreferenceValueForClassSettingsKey:(OCClassSettingsKey)key;

+ (BOOL)setUserPreferenceValue:(nullable id<NSSecureCoding>)value forClassSettingsKey:(OCClassSettingsKey)key;
- (BOOL)setUserPreferenceValue:(nullable id<NSSecureCoding>)value forClassSettingsKey:(OCClassSettingsKey)key;

@end

extern OCClassSettingsSourceIdentifier OCClassSettingsSourceIdentifierUserPreferences;

extern OCClassSettingsKey OCClassSettingsKeyUserPreferencesAllow;
extern OCClassSettingsKey OCClassSettingsKeyUserPreferencesDisallow;
extern OCClassSettingsIdentifier OCClassSettingsIdentifierUserPreferences;

NS_ASSUME_NONNULL_END
