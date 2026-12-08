//
//  OCXMLParserNode.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 07.03.18.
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


#import "OCXMLParserNode.h"

@implementation OCXMLParserNode

@synthesize attributes;
@synthesize name;
@synthesize keyValues = _keyValues;
@synthesize children = _children;

@synthesize retainChildren = _retainChildren;

- (instancetype)initWithXMLParser:(OCXMLParser *)xmlParser elementName:(NSString *)elementName namespaceURI:(NSString *)namespaceURI attributes:(NSDictionary<NSString *,NSString *> *)attributes error:(NSError *__autoreleasing *)outError
{
	if ((self = [self init]) != nil)
	{
		self.name = elementName;
		self.attributes = attributes;
	}
	
	return (self);
}

- (NSError *)xmlParser:(OCXMLParser *)xmlParser parseKey:(NSString *)key value:(id)value attributes:(NSDictionary <NSString*,NSString*> *)attributes
{
	id setValue = ((value==nil) ? [NSNull null] : value);

	if (_keyValues==nil)
	{
		_keyValues = [[NSMutableDictionary alloc] initWithObjectsAndKeys: setValue, key, nil];
	}
	else
	{
		id existingKeyValue = nil;

		if ((existingKeyValue = _keyValues[key]) == nil)
		{
			_keyValues[key] = setValue;
		}
		else
		{
			if ([existingKeyValue isKindOfClass:[NSMutableArray class]])
			{
				[(NSMutableArray *)existingKeyValue addObject:setValue];
			}
			else
			{
				_keyValues[key] = [[NSMutableArray alloc] initWithObjects:existingKeyValue, setValue, nil];
			}
		}
	}

	return (nil);
}

- (NSError *)xmlParser:(OCXMLParser *)xmlParser completedParsingForChild:(OCXMLParserNode *)child
{
	if (child != nil)
	{
		if (_retainChildren)
		{
			if (_children == nil)
			{
				_children = [NSMutableArray new];
			}

			[_children addObject:child];
		}
	}
	
	return (nil);
}

- (NSArray <OCXMLParserNode *> *)_nodesForXPathArray:(NSArray <NSString *> *)xPathArray index:(NSUInteger)index
{
	NSMutableArray <OCXMLParserNode *> *foundNodes = nil;
	BOOL isTarget = NO;
	NSUInteger xPathArrayCount = xPathArray.count;
	
	if (xPathArrayCount > index)
	{
		NSString *localPath = xPathArray[index];
		
		isTarget = ((xPathArrayCount-1) == index);
		
		for (OCXMLParserNode *xmlNode in _children)
		{
			if ([xmlNode.name isEqualToString:localPath])
			{
				if (isTarget)
				{
					if (foundNodes == nil)
					{
						foundNodes = [NSMutableArray new];
					}

					[foundNodes addObject:xmlNode];
				}
				else
				{
					NSArray *childFoundNodes;
					
					if ((childFoundNodes = [xmlNode _nodesForXPathArray:xPathArray index:(index+1)]) != nil)
					{
						if (foundNodes == nil)
						{
							foundNodes = [[NSMutableArray alloc] initWithArray:childFoundNodes];
						}
						else
						{
							[foundNodes addObjectsFromArray:childFoundNodes];
						}
					}
				}
			}
		}
	}
	
	return (foundNodes);
}

- (NSArray <OCXMLParserNode *> *)nodesForXPath:(NSString *)xPath
{
	if (xPath != nil)
	{
		return ([self _nodesForXPathArray:[xPath componentsSeparatedByString:@"/"] index:0]);
	}
	
	return (nil);
}

- (void)enumerateChildNodesWithName:(NSString *)name usingBlock:(void(^)(OCXMLParserNode *childNode))block
{
	if (block==nil) { return; }

	for (OCXMLParserNode *childNode in _children)
	{
		if ([childNode.name isEqualToString:name])
		{
			@autoreleasepool {
				block(childNode);
			}
		}
	}
}

- (void)enumerateChildNodesForTarget:(id)target withBlockForElementNames:(OCXMLParserNodeChildNodesEnumeratorDictionary)blockForElementNamesDict;
{
	for (OCXMLParserNode *childNode in _children)
	{
		if (childNode->name != nil)
		{
			void(^parseBlock)(id target, OCXMLParserNode *childNode);

			if ((parseBlock = blockForElementNamesDict[childNode->name]) != nil)
			{
				@autoreleasepool {
					parseBlock(target, childNode);
				}
			}
		}
	}
}

- (void)enumerateKeyValuesForTarget:(id)target withBlockForKeys:(OCXMLParserNodeKeyValueEnumeratorDictionary)blockForKeysDict
{
	[_keyValues enumerateKeysAndObjectsUsingBlock:^(NSString * _Nonnull key, id _Nonnull value, BOOL * _Nonnull stop) {
		void(^parseBlock)(id target, NSString *key, id value);

		if ((parseBlock = blockForKeysDict[key]) != nil)
		{
			@autoreleasepool {
				if ([value isKindOfClass:[NSArray class]])
				{
					for (id singleValue in (NSArray *)value)
					{
						parseBlock(target, key, singleValue);
					}
				}
				else
				{
					parseBlock(target, key, value);
				}
			}
		}
	}];
}

- (NSString *)description
{
	NSMutableString *childrenString = [NSMutableString new];
	
	for (OCXMLParserNode *parserNode in _children)
	{
		[childrenString appendFormat:@"%@, ", [parserNode description]];
	}

	return ([NSString stringWithFormat:@"<%@ attributes: %@ keyValues: %@ children: %@>", self.name, self.attributes, self.keyValues, childrenString]);
}
@end
