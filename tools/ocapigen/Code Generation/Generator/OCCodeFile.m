//
//  OCCodeFile.m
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

#import "OCCodeFile.h"

@implementation OCCodeFile

- (instancetype)initWithURL:(NSURL *)url generator:(nonnull OCCodeGenerator *)generator
{
	if ((self = [super init]) != nil)
	{
		_url = url;
		_segments = [NSMutableArray new];
		_generator = generator;

		[self read];
	}

	return (self);
}

- (void)read
{
	NSError *error = nil;
	NSString *contents = [NSString stringWithContentsOfURL:_url encoding:NSUTF8StringEncoding error:&error];

	NSArray<NSString *> *lines = [contents componentsSeparatedByString:[NSString stringWithFormat:@"\n"]];
	OCCodeFileSegment *segment = [[OCCodeFileSegment alloc] initWithAttributeHeaderLine:nil name:OCCodeFileSegmentNameLeadComment file:self generator:self.generator];

	[_segments addObject:segment];

	for (NSString *line in lines)
	{
		NSDictionary<OCCodeFileSegmentAttribute, id> *segmentHeaderAttributes;

		if ((segmentHeaderAttributes = [_generator decodeSegmentAttributesLine:line]) != nil)
		{
			if (![segmentHeaderAttributes[OCCodeFileSegmentAttributeName] isEqual:segment.name] || (segment.lines.count == 0))
			{
				[segment removeLastLineIfEmpty]; // remove extra trailing line

				segment = [[OCCodeFileSegment alloc] initWithAttributeHeaderLine:line name:segmentHeaderAttributes[OCCodeFileSegmentAttributeName] file:self generator:self.generator];
				[_segments addObject:segment];
			}
		}
		else
		{
			[segment _loadLine:line];
		}
	}
}

- (OCCodeFileSegment *)segmentForName:(OCCodeFileSegmentName)name
{
	return ([self segmentForName:name after:nil]);
}

- (OCCodeFileSegment *)segmentForName:(OCCodeFileSegmentName)name after:(OCCodeFileSegment *)afterSegment
{
	for (OCCodeFileSegment *segment in _segments)
	{
		if ([segment.name isEqual:name])
		{
			return (segment);
		}
	}

	OCCodeFileSegment *segment = [[OCCodeFileSegment alloc] initWithAttributeHeaderLine:nil name:name file:self generator:self.generator];
	segment.file = self;

	NSUInteger afterSegmentIdx = NSNotFound;

	if (afterSegment != nil)
	{
		afterSegmentIdx = [_segments indexOfObjectIdenticalTo:afterSegment];
	}

	if (afterSegmentIdx == NSNotFound)
	{
		[_segments addObject:segment];
	}
	else
	{
		[_segments insertObject:segment atIndex:afterSegmentIdx+1];
	}

	return (segment);
}

- (NSString *)composedFileContents
{
	NSMutableString *fileContents = [NSMutableString new];

	for (OCCodeFileSegment *segment in _segments)
	{
		if (segment.hasContent)
		{
			[fileContents appendFormat:@"%@\n", segment.composedSegment]; // add extra trailing line
		}
	}

	// Trim extraneous newlines from the end of the file
	while ([fileContents hasSuffix:@"\n\n"]) {
		[fileContents replaceCharactersInRange:NSMakeRange(fileContents.length-1, 1) withString:@""];
	}

	// Add one new line at the end
	[fileContents appendFormat:@"\n"];

	return (fileContents);
}

- (NSError *)write
{
	NSError *error=nil;

	[[self composedFileContents] writeToURL:_url atomically:YES encoding:NSUTF8StringEncoding error:&error];

	return (error);
}

@end
