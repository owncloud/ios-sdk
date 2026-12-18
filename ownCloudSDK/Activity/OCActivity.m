//
//  OCActivity.m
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

#import "OCActivity.h"
#import "OCActivityUpdate.h"
#import "NSError+OCError.h"

@implementation OCActivity

@synthesize identifier = _identifier;

@synthesize ranking = _ranking;

@synthesize localizedDescription = _localizedDescription;
@synthesize localizedStatusMessage = _localizedStatusMessage;

@synthesize progress = _progress;

@synthesize issue = _issue;

@synthesize isCancellable = _isCancellable;

+ (instancetype)withIdentifier:(OCActivityIdentifier)identifier description:(NSString *)description statusMessage:(nullable NSString *)statusMessage ranking:(NSInteger)ranking
{
	OCActivity *activity = [self new];

	activity.identifier = identifier;
	activity.localizedDescription = description;
	activity.localizedStatusMessage = statusMessage;
	activity.ranking = ranking;

	return (activity);
}

- (instancetype)initWithIdentifier:(OCActivityIdentifier)identifier
{
	if ((self = [super init]) != nil)
	{
		_identifier = identifier;
	}

	return (self);
}

- (void)cancel
{
	if (_isCancellable)
	{
		[self.progress cancel];
	}
}

- (NSError *)applyUpdate:(OCActivityUpdate *)update
{
	__block NSError *error = nil;

	if (update.type != OCActivityUpdateTypeProperty)
	{
		return (OCError(OCErrorInsufficientParameters));
	}

	[update.updatesByKeyPath enumerateKeysAndObjectsUsingBlock:^(NSString * _Nonnull keyPath, id<NSObject> value, BOOL * _Nonnull stop) {
		NSError *applicationError = nil;

		if ([value isEqual:[NSNull null]])
		{
			value = nil;
		}

		if ((applicationError = [self applyValue:value forKeyPath:keyPath]) != nil)
		{
			error = applicationError;
			*stop = YES;
		}
	}];

	return (error);
}

- (NSError *)applyValue:(nullable id <NSObject>)value forKeyPath:(NSString *)keyPath
{
	// Entrypoint for subclassing
	[self setValue:value forKeyPath:keyPath];

	return (nil);
}

@end
