//
//  OCXMLParser.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 06.03.18.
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

@class OCXMLParser;
@class OCXMLParserNode;

@protocol OCXMLObjectCreation <NSObject>

+ (NSString *)xmlElementNameForObjectCreation;
+ (instancetype)instanceFromNode:(OCXMLParserNode *)node xmlParser:(OCXMLParser *)xmlParser;

@end

typedef NSError *(^OCXMLParserElementValueConverter)(NSString *elementName, NSString *value, NSString *namespaceURI, NSDictionary <NSString*,NSString*> *attributes, id *convertedValue);

typedef void(^OCXMLParsedObjectStreamConsumer)(OCXMLParser *parser, NSError *error, id parsedObject);

@interface OCXMLParser : NSObject <NSXMLParserDelegate>
{
	NSXMLParser *_xmlParser;

	NSMutableDictionary<NSString *, Class> *_objectCreationClassByElementName;
	NSMutableDictionary<NSString *, OCXMLParserElementValueConverter> *_valueConverterByElementName;

	NSMutableArray<OCXMLParserNode *> *_stack;

	NSMutableArray<NSString *> *_elementPath;
	NSMutableArray<NSDictionary<NSString *,NSString *> *> *_elementAttributes;

	NSMutableArray<NSMutableString *> *_elementContents;
	NSMutableIndexSet *_elementContentsEmptyIndexes;
	NSMutableIndexSet *_elementObjectifiedIndexes;
	NSInteger _elementContentsLastIndex;

	NSInteger _objectCreationRetainDepth;
}

@property(readonly,strong) NSMutableArray<NSError *> *errors;
@property(readonly,strong) NSMutableArray *parsedObjects;
@property(copy) OCXMLParsedObjectStreamConsumer parsedObjectStreamConsumer;

@property(assign) BOOL forceRetain;
@property(strong,nonatomic) NSMutableDictionary <NSString *, id> *options;
@property(strong,nonatomic) NSMutableDictionary <NSString *, id> *userInfo;

#pragma mark - Init & Dealloc
- (instancetype)initWithParser:(NSXMLParser *)xmlParser;
- (instancetype)initWithData:(NSData *)xmlData;
- (instancetype)initWithURL:(NSURL *)url;

#pragma mark - Specify classes
- (void)addObjectCreationClasses:(NSArray <Class> *)classes;

#pragma mark - Parse
- (BOOL)parse;
- (void)abort; //!< must be called from the NSXMLParser delegate - that includes .parsedObjectStreamConsumer

@end
