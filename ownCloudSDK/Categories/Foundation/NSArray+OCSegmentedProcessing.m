//
//  NSArray+OCSegmentedProcessing.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 03.08.20.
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

#import "NSArray+OCSegmentedProcessing.h"

@implementation NSArray (OCSegmentedProcessing)

- (void)enumerateObjectsWithTransformer:(id _Nullable(^)(id obj, NSUInteger idx, BOOL *stop))transformer process:(void(^)(NSArray *transformedObjects, NSUInteger processed, NSUInteger total, BOOL *stop))process segmentSize:(NSUInteger)segmentSize
{
	NSUInteger total = self.count;
	NSMutableArray *transformedObjects = [[NSMutableArray alloc] initWithCapacity:((segmentSize > total) ? total : segmentSize)];

	void (^processTransformedObjects)(NSUInteger idx, BOOL *stop) = ^(NSUInteger idx, BOOL *stop) {
		@autoreleasepool {
			// Process transformed objects
			process(transformedObjects, idx, total, stop);

			// Drain previously transformed objects
			[transformedObjects removeAllObjects];
		}
	};

	// Transform
	[self enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
		id transformedObject;

		if ((transformedObject = transformer(obj, idx, stop)) != nil)
		{
			[transformedObjects addObject:transformedObject];
		}

		// Process segment
		if (((idx+1) % segmentSize) == 0)
		{
			processTransformedObjects(idx+1, stop);
		}
	}];

	if (transformedObjects.count > 0)
	{
		// Process remaining objects
		BOOL stop = NO;
		processTransformedObjects(total, &stop);
	}

	transformedObjects = nil;
}

@end
