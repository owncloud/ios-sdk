//
//  OCSignalRecord.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 28.09.20.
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

#import "OCSignalRecord.h"
#import "OCEvent.h"

@implementation OCSignalRecord

- (instancetype)initWithSignalUUID:(OCSignalUUID)signalUUID
{
	if ((self = [super init]) != nil)
	{
		_signalUUID = signalUUID;
		_consumers = [NSMutableArray new];
	}

	return (self);
}

- (void)addConsumer:(OCSignalConsumer *)consumer
{
	if (_consumers == nil)
	{
		_consumers = [NSMutableArray new];
	}
	else
	{
		if (![_consumers isKindOfClass:NSMutableArray.class])
		{
			_consumers = [[NSMutableArray alloc] initWithArray:_consumers];
		}
	}

	[(NSMutableArray *)_consumers addObject:consumer];
}

- (void)removeConsumer:(OCSignalConsumer *)consumer
{
	if (_consumers != nil)
	{
		if (![_consumers isKindOfClass:NSMutableArray.class])
		{
			_consumers = [[NSMutableArray alloc] initWithArray:_consumers];
		}

		[(NSMutableArray *)_consumers removeObject:consumer];
	}
}

- (BOOL)removeConsumersMatching:(BOOL(^)(OCSignalConsumer *storedConsumer))matcher onlyFirstMatch:(BOOL)onlyFirstMatch
{
	if (_consumers != nil)
	{
		NSMutableArray<OCSignalConsumer *> *modifiedConsumers = nil;

		for (OCSignalConsumer *storedConsumer in _consumers)
		{
			if (matcher(storedConsumer))
			{
				if (modifiedConsumers == nil)
				{
					modifiedConsumers = [[NSMutableArray alloc] initWithArray:_consumers];
				}

				[modifiedConsumers removeObject:storedConsumer];

				if (onlyFirstMatch)
				{
					break;
				}
			}
		}

		if (modifiedConsumers != nil)
		{
			_consumers = modifiedConsumers;

			return (YES);
		}
	}

	return (NO);
}

#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
	if ((self = [super init]) != nil)
	{
		_signalUUID = [coder decodeObjectOfClass:NSString.class forKey:@"signalUUID"];

		_signal = [coder decodeObjectOfClass:OCSignal.class forKey:@"signal"];
		_consumers = [coder decodeObjectOfClasses:OCEvent.safeClasses forKey:@"consumers"];
	}

	return (self);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
	[coder encodeObject:_signalUUID forKey:@"signalUUID"];

	[coder encodeObject:_signal forKey:@"signal"];
	[coder encodeObject:_consumers forKey:@"consumers"];
}

@end
