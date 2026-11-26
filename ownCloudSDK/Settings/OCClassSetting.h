//
//  OCClassSetting.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 19.11.20.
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

NS_ASSUME_NONNULL_BEGIN

@class OCClassSetting;

typedef NS_OPTIONS(NSInteger, OCClassSettingChangeType)
{
	OCClassSettingChangeTypeNone = 0,

	OCClassSettingChangeTypeInitial = (1<<0),
	OCClassSettingChangeTypeValue = (1<<1),
	OCClassSettingChangeTypeIsUserConfigurable = (1<<2)
};

typedef void(^OCClassSettingObserver)(id owner, OCClassSetting *setting, OCClassSettingChangeType type, id _Nullable oldValue, id _Nullable newValue);

@interface OCClassSetting : NSObject

@property(strong,readonly) OCClassSettingsFlatIdentifier identifier;

@property(strong,readonly) Class settingsClass;
@property(strong,readonly) OCClassSettingsIdentifier settingsIdentifier;
@property(strong,readonly) OCClassSettingsKey settingsKey;

#pragma mark - Convenience
@property(nonatomic,readonly) BOOL isUserConfigurable;

#pragma mark - Initializers
+ (nullable instancetype)settingForClass:(Class<OCClassSettingsSupport>)settingsClass key:(OCClassSettingsKey)key;

#pragma mark - Observation
- (void)addObserver:(OCClassSettingObserver)observer withOwner:(id)owner;
- (void)removeAllObserversForOwner:(id)owner;

@end

@interface NSObject (OCClassSetting)

+ (nullable OCClassSetting *)classSettingForKey:(OCClassSettingsKey)key;
- (nullable OCClassSetting *)classSettingForKey:(OCClassSettingsKey)key;

@end

NS_ASSUME_NONNULL_END
