//
//  OCYAMLNode.h
//  ocapigen
//
//  Created by Felix Schwarz on 26.01.22.
//  Copyright © 2022 ownCloud GmbH. All rights reserved.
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

typedef NSString* OCYAMLPath;
typedef NSString* OCYAMLReference;

NS_ASSUME_NONNULL_BEGIN

#define OCTypedCast(var,className) ([var isKindOfClass:[className class]] ? ((className *)var) : nil)

@interface OCYAMLNode : NSObject

@property(weak,nullable) OCYAMLNode *parentNode;

@property(assign) NSUInteger indentLevel;

@property(strong,readonly) NSString *name;
@property(strong,nullable) id value;

@property(strong) NSMutableDictionary<NSString *, OCYAMLNode *> *childrenByName;
@property(strong) NSMutableArray<OCYAMLNode *> *children;

@property(strong,readonly,nonatomic) OCYAMLPath path;

- (instancetype)initWithName:(NSString *)name value:(nullable id)value;
- (void)addChild:(OCYAMLNode *)child;

@end

NS_ASSUME_NONNULL_END
