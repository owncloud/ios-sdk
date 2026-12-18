//
//  OCDiagnosticNode.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.07.20.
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

#import "OCDiagnosticNode.h"

@implementation OCDiagnosticNode

+ (instancetype)withLabel:(NSString *)label content:(NSString *)content
{
	OCDiagnosticNode *node = [[self alloc] initWithType:OCDiagnosticNodeTypeInfo];

	node.label = label;
	node.content = content;

	return (node);
}

+ (instancetype)withLabel:(NSString *)label action:(OCDiagnosticNodeAction)action
{
	OCDiagnosticNode *node = [[self alloc] initWithType:OCDiagnosticNodeTypeAction];

	node.label = label;
	node.action = action;

	return (node);
}

+ (instancetype)withLabel:(NSString *)label children:(NSArray<OCDiagnosticNode *> *)children
{
	OCDiagnosticNode *node = [[self alloc] initWithType:OCDiagnosticNodeTypeGroup];

	node.label = label;
	node.children = children;

	return (node);
}

- (instancetype)initWithType:(OCDiagnosticNodeType)type
{
	if ((self = [super init]) != nil)
	{
		_type = type;
	}

	return (self);
}

- (BOOL)isEmpty
{
	switch (_type)
	{
		case OCDiagnosticNodeTypeInfo:
			return (_content == nil);
		break;

		case OCDiagnosticNodeTypeGroup:
			return (_children.count == 0);
		break;

		case OCDiagnosticNodeTypeAction:
			return (_action == nil);
		break;
	}

	return (NO);
}

- (instancetype)withIdentifier:(OCDiagnosticNodeIdentifier)identifier
{
	self.identifier = identifier;

	return (self);
}

- (nullable NSString *)_composeMarkdownWithLevel:(NSUInteger)level
{
	if (_type != OCDiagnosticNodeTypeGroup) { return(nil); }

	NSMutableString *markdown = [NSMutableString new];

	NSString *(^htmlify)(NSString *) = ^(NSString *text) {
		return ([[text stringByReplacingOccurrencesOfString:@">" withString:@"&gt;"] stringByReplacingOccurrencesOfString:@"<" withString:@"&lt;"]);
	};

	if (level == 1)
	{
		[markdown appendFormat:@"%@ %@\n", [@"" stringByPaddingToLength:level withString:@"#" startingAtIndex:0], htmlify(self.label)];
	}
	[markdown appendFormat:@"<table>\n"];

	for (OCDiagnosticNode *node in _children)
	{
		if (!node.isEmpty)
		{
			switch (node.type)
			{
				case OCDiagnosticNodeTypeInfo:
					[markdown appendFormat:@"<tr><td nowrap valign=\"top\">%@</td><td><code>%@</code></td></tr>\n", htmlify(node.label), htmlify(node.content)];
				break;

				case OCDiagnosticNodeTypeAction:
				break;

				case OCDiagnosticNodeTypeGroup:
					[markdown appendFormat:@"<tr><td nowrap valign=\"top\">%@</td><td>\n%@\n</td></tr>\n", htmlify(node.label), [node _composeMarkdownWithLevel:level+1]];
				break;
			}
		}
	}

	[markdown appendFormat:@"</table>\n"];

	return (markdown);
}

- (nullable NSString *)composeMarkdown
{
	return ([self _composeMarkdownWithLevel:1]);
}

@end
