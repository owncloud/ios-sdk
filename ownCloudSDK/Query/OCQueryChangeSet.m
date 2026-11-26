//
//  OCQueryChangeSet.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 06.02.18.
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

#import "OCQueryChangeSet.h"

@implementation OCQueryChangeSet

#pragma mark - Init & Dealloc
- (instancetype)initWithQueryResult:(NSArray <OCItem *> *)queryResult relativeTo:(NSArray <OCItem *> *)previousQueryResult
{
	if ((self = [super init]) != nil)
	{
		// Minimum implementation
		self.queryResult = queryResult;

		self.containsChanges = YES;
		self.contentSwap = YES;
	}

	return(self);
}

#pragma mark - Change set enumeration
- (void)enumerateChangesUsingBlock:(OCQueryChangeSetEnumerator)enumerator
{
	if (_containsChanges)
	{
		if (_contentSwap)
		{
			enumerator(self, OCQueryChangeSetOperationContentSwap, self.queryResult, nil);
		}
		else
		{
			if (_updatedItems.count > 0)
			{
				enumerator(self, OCQueryChangeSetOperationUpdate, self.updatedItems, self.updatedItemsIndexSet);
			}

			if (_removedItems.count > 0)
			{
				enumerator(self, OCQueryChangeSetOperationRemove, self.removedItems, self.removedItemsIndexSet);
			}

			if (_insertedItems.count > 0)
			{
				enumerator(self, OCQueryChangeSetOperationInsert, self.insertedItems, self.insertedItemsIndexSet);
			}
		}
	}
}

@end
