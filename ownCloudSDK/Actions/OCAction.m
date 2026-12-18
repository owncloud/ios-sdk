//
//  OCAction.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 29.05.22.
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

#import "OCAction.h"

@interface OCAction ()
{
	OCDataItemReference _reference;
}
@end

@implementation OCAction

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_reference = NSUUID.UUID.UUIDString;
		_properties = [NSMutableDictionary new];
	}

	return (self);
}

- (instancetype)initWithTitle:(NSString *)title icon:(nullable UIImage *)icon action:(nullable OCActionBlock)actionBlock
{
	if ((self = [self init]) != nil)
	{
		_title = title;
		_icon = icon;
		self.actionBlock = actionBlock;
	}

	return (self);
}

- (void)runActionWithOptions:(OCActionRunOptions)options completionHandler:(void(^)(NSError * _Nullable error))completionHandler
{
	if (completionHandler == nil)
	{
		// Provide dummy completionHandler if none is provided
		completionHandler = ^(NSError *error){
		};
	}

	if (_actionBlock != nil)
	{
		_actionBlock(self, options, completionHandler);
	}
	else
	{
		completionHandler(nil);
	}
}

- (OCDataItemReference)dataItemReference
{
	return ((_identifier != nil) ? _identifier : _reference);
}

- (OCDataItemType)dataItemType
{
	return (OCDataItemTypeAction);
}

- (OCDataItemVersion)dataItemVersion
{
	return ((_version != nil) ? _version : _reference);
}

@end
