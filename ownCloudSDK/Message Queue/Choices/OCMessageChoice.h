//
//  OCMessageChoice.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.06.20.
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
#import "OCIssueChoice.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSString* OCMessageChoiceIdentifier NS_TYPED_ENUM;
typedef NSDictionary<NSString*,id<NSSecureCoding>>* OCMessageChoiceMetaData;

@interface OCMessageChoice : NSObject <NSSecureCoding>

@property(assign) OCIssueChoiceType type;

@property(strong) OCMessageChoiceIdentifier identifier;
@property(strong) NSString *label;

@property(nullable,strong) OCMessageChoiceMetaData metaData;

+ (instancetype)choiceOfType:(OCIssueChoiceType)type identifier:(OCMessageChoiceIdentifier)identifier label:(NSString *)label metaData:(nullable OCMessageChoiceMetaData)metaData;

@end

extern OCMessageChoiceIdentifier OCMessageChoiceIdentifierOK;
extern OCMessageChoiceIdentifier OCMessageChoiceIdentifierRetry;
extern OCMessageChoiceIdentifier OCMessageChoiceIdentifierCancel;

NS_ASSUME_NONNULL_END
