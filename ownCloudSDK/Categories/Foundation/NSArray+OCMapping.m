//
//  NSArray+OCMapping.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 17.05.22.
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

#import "NSArray+OCMapping.h"

@implementation NSArray (OCMapping)

- (NSMutableDictionary *)dictionaryUsingMapper:(OCObjectToKeyMapper)mapper
{
	NSMutableDictionary *dict = [[NSMutableDictionary alloc] initWithCapacity:self.count];

	for (id obj in self)
	{
		id objKey;

		if ((objKey = mapper(obj)) != nil)
		{
			[dict setObject:obj forKey:objKey];
		}
	}

	return (dict);
}

- (NSMutableSet *)setUsingMapper:(OCObjectToObjectMapper)mapper;
{
	NSMutableSet *set = [[NSMutableSet alloc] initWithCapacity:self.count];

	for (id obj in self)
	{
		id objKey;

		if ((objKey = mapper(obj)) != nil)
		{
			[set addObject:objKey];
		}
	}

	return (set);
}

- (NSMutableArray *)arrayUsingMapper:(OCObjectToObjectMapper)mapper
{
	NSMutableArray *array = [[NSMutableArray alloc] initWithCapacity:self.count];

	for (id obj in self)
	{
		id objKey;

		if ((objKey = mapper(obj)) != nil)
		{
			[array addObject:objKey];
		}
	}

	return (array);
}

@end
