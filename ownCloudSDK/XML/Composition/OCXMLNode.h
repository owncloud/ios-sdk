//
//  OCXMLNode.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 05.03.18.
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

typedef NS_ENUM(NSUInteger, OCXMLNodeKind)
{
	OCXMLNodeKindDocument,
	OCXMLNodeKindElement,
	OCXMLNodeKindAttribute,
	OCXMLNodeKindNamespace,
	OCXMLNodeKindComment
};

@interface OCXMLNode : NSObject
{
	OCXMLNodeKind _kind;

	__weak OCXMLNode *_parent;
	
	NSMutableArray<OCXMLNode *> *_children;
	NSMutableArray<OCXMLNode *> *_attributes;

	NSString *_name;

	id _objectValue;
	NSString *_stringValue;
}

@property(assign) OCXMLNodeKind kind;

@property(weak) OCXMLNode *parent;
@property(strong,nonatomic) NSMutableArray<OCXMLNode *> *children;
@property(strong,nonatomic) NSMutableArray<OCXMLNode *> *attributes;

@property(strong) NSString *name;

@property(strong,nonatomic) id objectValue;
@property(strong,nonatomic) NSString *stringValue;

+ (instancetype)documentWithRootElement:(OCXMLNode *)rootNode;

+ (instancetype)elementWithName:(NSString *)name;

+ (instancetype)elementWithName:(NSString *)name stringValue:(NSString *)stringValue;

+ (instancetype)elementWithName:(NSString *)name children:(NSArray <OCXMLNode *> *)children;

+ (instancetype)elementWithName:(NSString *)name attributes:(NSArray <OCXMLNode *> *)attributes children:(NSArray <OCXMLNode *> *)children;

+ (instancetype)elementWithName:(NSString *)name attributes:(NSArray <OCXMLNode *> *)attributes;

+ (instancetype)elementWithName:(NSString *)name attributes:(NSArray <OCXMLNode *> *)attributes stringValue:(NSString *)stringValue;

+ (instancetype)attributeWithName:(NSString *)name stringValue:(NSString *)stringValue;

+ (instancetype)namespaceWithName:(NSString *)name stringValue:(NSString *)stringValue;

+ (instancetype)commentWithContent:(NSString *)comment;

- (NSArray <OCXMLNode *> *)nodesForXPath:(NSString *)xPath;

- (void)addChild:(OCXMLNode *)child;
- (void)addChildren:(NSArray <OCXMLNode *> *)children;

- (void)removeChild:(OCXMLNode *)child;
- (void)removeFromParent;

- (NSString *)XMLString;
- (NSData *)XMLUTF8Data;

@end
