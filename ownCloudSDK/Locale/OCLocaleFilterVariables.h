//
//  OCLocaleFilterVariables.h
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

#import "OCLocaleFilter.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSString * _Nullable(^OCLocaleFilterVariableSource)(void);

@interface OCLocaleFilterVariables : OCLocaleFilter

@property(class,readonly,nonatomic,strong) OCLocaleFilterVariables *shared;

- (void)setVariable:(NSString *)variableName value:(nullable NSString *)value;
- (void)setVariable:(NSString *)variableName source:(nullable OCLocaleFilterVariableSource)source;

@end

extern OCLocaleOptionKey OCLocaleOptionKeyVariables;

NS_ASSUME_NONNULL_END
