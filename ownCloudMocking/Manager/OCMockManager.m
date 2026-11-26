//
//  OCMockManager.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 11.07.18.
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

#import "OCMockManager.h"

@implementation OCMockManager

+ (OCMockManager *)sharedMockManager
{
	static dispatch_once_t onceToken;
	static OCMockManager *sharedMockManager;

	dispatch_once(&onceToken, ^{
		sharedMockManager = [OCMockManager new];
	});

	return (sharedMockManager);
}

#pragma mark - Init & Dealloc
- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_mockBlocksByLocation = [NSMutableDictionary new];
	}

	return(self);
}

- (void)setMockingBlock:(id)block forLocation:(OCMockLocation)location
{
	@synchronized(self)
	{
		if (block != nil)
		{
			_mockBlocksByLocation[location] = block;
		}
		else
		{
			[_mockBlocksByLocation removeObjectForKey:location];
		}
	}
}

- (void)addMockingBlocks:(NSDictionary <OCMockLocation, id> *)mockingBlocks
{
	if (mockingBlocks != nil)
	{
		@synchronized(self)
		{
			[_mockBlocksByLocation addEntriesFromDictionary:mockingBlocks];
		}
	}
}

- (void)removeAllMockingBlocks
{
	@synchronized(self)
	{
		[_mockBlocksByLocation removeAllObjects];
	}
}

- (void)removeMockingBlockAtLocation:(OCMockLocation)mockLocation
{
	if (mockLocation != nil)
	{
		@synchronized(self)
		{
			[_mockBlocksByLocation removeObjectForKey:mockLocation];
		}
	}
}

- (void)removeMockingBlocksForClass:(Class)aClass
{
	NSString *className = NSStringFromClass(aClass);

	if (className != nil)
	{
		NSMutableArray <OCMockLocation> *removalLocations = [NSMutableArray new];
		NSString *classNamePrefix = [className stringByAppendingString:@"."];

		@synchronized(self)
		{
			for (OCMockLocation mockLocation in _mockBlocksByLocation)
			{
				if ([mockLocation hasPrefix:classNamePrefix])
				{
					[removalLocations addObject:mockLocation];
				}
			}

			[_mockBlocksByLocation removeObjectsForKeys:removalLocations];
		}
	}
}

- (id)mockingBlockForLocation:(OCMockLocation)mockLocation
{
	if (mockLocation == nil) { return(nil); }

	@synchronized(self)
	{
		return (_mockBlocksByLocation[mockLocation]);
	}
}


@end
