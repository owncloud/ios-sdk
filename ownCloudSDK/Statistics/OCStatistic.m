//
//  OCStatistic.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.10.22.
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

#import "OCStatistic.h"

@implementation OCStatistic

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_uuid = NSUUID.UUID.UUIDString;
	}

	return (self);
}

- (NSString *)localizedSize
{
	if (_sizeInBytes != nil)
	{
		return ([NSByteCountFormatter stringFromByteCount:_sizeInBytes.longLongValue countStyle:NSByteCountFormatterCountStyleFile]);
	}

	return (nil);
}

- (OCDataItemType)dataItemType
{
	return (OCDataItemTypeStatistic);
}

- (OCDataItemReference)dataItemReference
{
	return (_uuid);
}

- (OCDataItemVersion)dataItemVersion
{
	return (@((_fileCount.unsignedIntegerValue * _folderCount.unsignedIntegerValue) + _fileCount.unsignedIntegerValue - _folderCount.unsignedIntegerValue + _sizeInBytes.unsignedIntegerValue));
}

@end
