//
//  OCSchema.h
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
#import "OCSchemaProperty.h"
#import "OCYAMLNode.h"
#import "OCYAMLParser.h"

typedef NSString* OCSchemaType;

NS_ASSUME_NONNULL_BEGIN

@interface OCSchema : NSObject

@property(strong) NSString *name;
@property(strong,nullable) NSString *desc;

@property(strong,nullable) OCSchemaType type;
@property(strong,nullable) OCYAMLNode *schemaNode;

@property(strong,nullable) NSArray<NSString *> *enumValues;

@property(strong) OCYAMLPath yamlPath;

@property(strong) NSMutableArray<OCSchemaProperty *> *properties;

- (instancetype)initWithYAMLNode:(OCYAMLNode *)node parser:(OCYAMLParser *)parser;

@end

extern OCSchemaType OCSchemaTypeObject;
extern OCSchemaType OCSchemaTypeString;

NS_ASSUME_NONNULL_END
