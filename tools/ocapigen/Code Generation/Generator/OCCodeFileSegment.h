//
//  OCCodeFileSegment.h
//  ocapigen
//
//  Created by Felix Schwarz on 27.01.22.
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

@class OCCodeGenerator;
@class OCCodeFile;

typedef NSString* OCCodeFileSegmentName NS_TYPED_ENUM;

typedef NSString* OCCodeFileSegmentAttribute NS_TYPED_ENUM;

NS_ASSUME_NONNULL_BEGIN

@interface OCCodeFileSegment : NSObject

@property(weak,nullable) OCCodeGenerator *generator;
@property(weak,nullable) OCCodeFile *file;

@property(strong,nonatomic) OCCodeFileSegmentName name;

@property(assign,nonatomic) BOOL locked;

@property(strong,nullable,nonatomic) NSDictionary<OCCodeFileSegmentAttribute, id> *attributes;
@property(strong,nonatomic) NSString *attributeHeaderLine;

@property(strong) NSMutableArray<NSString *> *lines;

- (instancetype)initWithAttributeHeaderLine:(nullable NSString *)attributeHeaderLine name:(OCCodeFileSegmentName)name file:(OCCodeFile *)file generator:(OCCodeGenerator *)generator;

- (void)addLine:(NSString *)line, ... NS_FORMAT_FUNCTION(1,2);

- (instancetype)clear;
- (void)removeLastLineIfEmpty;

- (NSString *)composedSegment;
- (BOOL)hasContent;

@end

@interface OCCodeFileSegment (Internal)
- (void)_loadLine:(NSString *)line;
@end

extern OCCodeFileSegmentAttribute OCCodeFileSegmentAttributeName;
extern OCCodeFileSegmentAttribute OCCodeFileSegmentAttributeLocked;
extern OCCodeFileSegmentAttribute OCCodeFileSegmentAttributeCustomPropertyTypes;
extern OCCodeFileSegmentAttribute OCCodeFileSegmentAttributeCustomPropertyNames;

extern OCCodeFileSegmentName OCCodeFileSegmentNameLeadComment;
extern OCCodeFileSegmentName OCCodeFileSegmentNameIncludes;
extern OCCodeFileSegmentName OCCodeFileSegmentNameForwardDeclarations;
extern OCCodeFileSegmentName OCCodeFileSegmentNameTypeLeadIn;
extern OCCodeFileSegmentName OCCodeFileSegmentNameTypeSerialization;
extern OCCodeFileSegmentName OCCodeFileSegmentNameTypeStructSerialization;
extern OCCodeFileSegmentName OCCodeFileSegmentNameTypeNativeSerialization;
extern OCCodeFileSegmentName OCCodeFileSegmentNameTypeNativeDeserialization;
extern OCCodeFileSegmentName OCCodeFileSegmentNameTypeDebugDescription;
extern OCCodeFileSegmentName OCCodeFileSegmentNameTypeProperties;
extern OCCodeFileSegmentName OCCodeFileSegmentNameTypeProtected;
extern OCCodeFileSegmentName OCCodeFileSegmentNameTypeLeadOut;

NS_ASSUME_NONNULL_END
