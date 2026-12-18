//
//  OCActivityUpdate.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.01.19.
//  Copyright © 2019 ownCloud GmbH. All rights reserved.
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

#import "OCActivityUpdate.h"

@implementation OCActivityUpdate

@synthesize type = _type;
@synthesize identifier = _identifier;
@synthesize updatesByKeyPath = _updatesByKeyPath;

+ (instancetype)publishingActivity:(OCActivity *)activity
{
	OCActivityUpdate *update = [OCActivityUpdate new];

	update->_type = OCActivityUpdateTypePublish;
	update->_activity = activity;
	update->_identifier = activity.identifier;

	return (update);
}

+ (instancetype)unpublishActivityForIdentifier:(OCActivityIdentifier)identifier
{
	OCActivityUpdate *update = [OCActivityUpdate new];

	update->_type = OCActivityUpdateTypeUnpublish;
	update->_identifier = identifier;

	return (update);
}

+ (instancetype)updatingActivityForIdentifier:(OCActivityIdentifier)identifier
{
	OCActivityUpdate *update = [OCActivityUpdate new];

	update->_type = OCActivityUpdateTypeProperty;
	update->_identifier = identifier;

	return (update);
}

+ (instancetype)publishingActivityFor:(id<OCActivitySource>)source
{
	return ([self publishingActivity:[source provideActivity]]);
}

+ (instancetype)unpublishActivityFor:(id<OCActivitySource>)source
{
	return ([self unpublishActivityForIdentifier:source.activityIdentifier]);
}

+ (instancetype)updatingActivityFor:(id<OCActivitySource>)source
{
	return ([self updatingActivityForIdentifier:source.activityIdentifier]);
}

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_updatesByKeyPath = [NSMutableDictionary new];
	}

	return(self);
}

- (instancetype)withStatusMessage:(NSString *)statusMessage
{
	_updatesByKeyPath[@"localizedStatusMessage"] = statusMessage;

	return (self);
}

- (instancetype)withProgress:(nullable NSProgress *)progress
{
	_updatesByKeyPath[@"progress"] = progress;

	return (self);
}

- (instancetype)withState:(OCActivityState)state
{
	_updatesByKeyPath[@"state"] = @(state);

	return (self);
}

@end
