//
//  OCLogToggle.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 11.12.18.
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

#import <Foundation/Foundation.h>
#import "OCLogComponent.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSString* OCLogOption NS_TYPED_EXTENSIBLE_ENUM;

@interface OCLogToggle : OCLogComponent

@property(strong) NSString *localizedName;

- (instancetype)initWithIdentifier:(OCLogOption)identifier localizedName:(NSString *)localizedName;

@end

extern OCLogOption OCLogOptionLogRequestsAndResponses;
extern OCLogOption OCLogOptionLogFileOperations;

NS_ASSUME_NONNULL_END
