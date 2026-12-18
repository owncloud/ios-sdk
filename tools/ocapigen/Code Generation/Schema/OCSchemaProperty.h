//
//  OCSchemaProperty.h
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
#import "OCSchemaConstraint.h"
#import "OCYAMLNode.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSString* OCSchemaPropertyType NS_TYPED_ENUM;
typedef NSString* OCSchemaPropertyFormat;
typedef NSString* OCSchemaPropertyPattern;

@class OCSchema;

@interface OCSchemaProperty : NSObject

@property(weak) OCSchema *schema;
@property(strong) OCYAMLNode *yamlNode;

@property(strong) NSString *name;
@property(strong,nullable) OCSchemaPropertyType desc;

@property(strong) OCSchemaPropertyType type;
@property(strong,nullable) OCSchemaPropertyType itemType;
@property(strong,nullable) OCSchemaPropertyFormat format;
@property(strong,nullable) OCSchemaPropertyPattern pattern;

@property(readonly,nonatomic) BOOL isCollection;
@property(assign) BOOL required;

@property(strong) NSMutableArray<OCSchemaConstraint *> *constraints;

@end

NS_ASSUME_NONNULL_END
