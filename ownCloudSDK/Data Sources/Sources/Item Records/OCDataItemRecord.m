//
//  OCDataItemRecord.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.03.22.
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

#import "OCDataItemRecord.h"
#import "OCDataSource.h"

@implementation OCDataItemRecord

- (instancetype)initWithSource:(nullable OCDataSource *)source itemType:(OCDataItemType)type itemReference:(OCDataItemReference)itemRef hasChildren:(BOOL)hasChildren item:(nullable id<OCDataItem>)item
{
	if ((self = [super init]) != nil)
	{
		_source = source;

		_type = type;
		_reference = itemRef;

		_hasChildren = hasChildren;

		_item = item;
	}

	return (self);
}

- (instancetype)initWithSource:(nullable OCDataSource *)source item:(nullable id<OCDataItem>)item hasChildren:(BOOL)hasChildren
{
	return ([self initWithSource:source itemType:item.dataItemType itemReference:item.dataItemReference hasChildren:hasChildren item:item]);
}

- (void)retrieveItemWithCompletionHandler:(void (^)(NSError * _Nullable, OCDataItemRecord * _Nullable))completionHandler
{
	OCDataSource *strongSource;

	if (_item != nil)
	{
		completionHandler(nil, self);
		return;
	}

	if ((strongSource = _source) != nil)
	{
		[strongSource retrieveItemForRef:_reference reusingRecord:self completionHandler:^(NSError * _Nullable error, OCDataItemRecord * _Nullable record) {
			if (completionHandler != nil)
			{
				completionHandler(error, record);
			}
		}];
	}
}

@end
