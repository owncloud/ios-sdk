//
//  OCMessageTemplate.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 30.03.20.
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
#import "OCMessageChoice.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSString* OCMessageTemplateIdentifier NS_TYPED_ENUM;

typedef NSString* OCMessageTemplateOptionKey NS_TYPED_ENUM;
typedef NSDictionary<OCMessageTemplateOptionKey,id>* OCMessageTemplateOptions;

@interface OCMessageTemplate : NSObject

#pragma mark - Template properties
@property(strong) OCMessageTemplateIdentifier identifier;
@property(strong,nullable) NSString *categoryName;

@property(strong,nullable) NSArray<OCMessageChoice *> *choices;

@property(strong,nullable) OCMessageTemplateOptions options;

#pragma mark - Template creation
+ (instancetype)templateWithIdentifier:(OCMessageTemplateIdentifier)identifier categoryName:(nullable NSString *)categoryName choices:(NSArray<OCMessageChoice *> *)choices options:(nullable OCMessageTemplateOptions)options;

#pragma mark - Template management
+ (void)registerTemplates:(NSArray<OCMessageTemplate *> *)syncIssueTemplates;
+ (nullable OCMessageTemplate *)templateForIdentifier:(OCMessageTemplateIdentifier)templateIdentifier;
+ (nullable NSArray<OCMessageTemplate *> *)templates;

@end

NS_ASSUME_NONNULL_END
