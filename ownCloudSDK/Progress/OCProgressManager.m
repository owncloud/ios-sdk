//
//  OCProgressManager.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 19.02.19.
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

#import "OCProgressManager.h"
#import "OCProgress.h"
#import "OCHTTPPipelineManager.h"
#import "OCCoreManager.h"
#import "OCCore+SyncEngine.h"

@implementation OCProgressManager
{
	NSMutableDictionary<OCProgressID, OCProgress *> *_progressByID;
}

+ (OCProgressManager *)sharedProgressManager
{
	static dispatch_once_t onceToken;
	static OCProgressManager *sharedProgressManager = nil;

	dispatch_once(&onceToken, ^{
		sharedProgressManager = [OCProgressManager new];
	});

	return (sharedProgressManager);
}

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_progressByID = [NSMutableDictionary new];
	}

	return (self);
}

- (id<OCProgressResolver>)resolverForPathElement:(OCProgressPathElementIdentifier)pathElementIdentifier withContext:(OCProgressResolutionContext)context
{
	if ([pathElementIdentifier isEqual:OCProgressPathElementIdentifierHTTPRequestRoot])
	{
		return (OCHTTPPipelineManager.sharedPipelineManager);
	}

	if ([pathElementIdentifier isEqual:OCProgressPathElementIdentifierCoreRoot])
	{
		return (OCCoreManager.sharedCoreManager);
	}

	if ([pathElementIdentifier isEqual:OCProgressPathElementIdentifierManagerRoot])
	{
		return (self);
	}

	return (nil);
}

- (NSProgress *)resolveProgress:(OCProgress *)progress withContext:(OCProgressResolutionContext)context
{
	NSProgress *resolvedProgress = nil;

	if ([progress nextPathElementIsLast])
	{
		OCProgressID progressID;

		if ((progressID = progress.nextPathElement) != nil)
		{
			return ([[self registeredProgressWithIdentifier:progressID] resolveWith:nil context:context]);
		}
	}

	return (resolvedProgress);
}

#pragma mark - Registered progress objects
- (nullable OCProgress *)registeredProgressWithIdentifier:(OCProgressID)progressID
{
	if (progressID != nil)
	{
		@synchronized(self)
		{
			return (_progressByID[progressID]);
		}
	}

	return (nil);
}

- (void)registerProgress:(OCProgress *)progress
{
	OCProgressID progressID = progress.identifier;

	if (progressID != nil)
	{
		@synchronized(self)
		{
			_progressByID[progressID] = progress;
		}
	}
}

- (void)unregisterProgress:(OCProgress *)progress
{
	OCProgressID progressID = progress.identifier;

	if (progressID != nil)
	{
		@synchronized(self)
		{
			_progressByID[progressID] = nil;
		}
	}
}

@end

OCProgressPathElementIdentifier OCProgressPathElementIdentifierManagerRoot = @"_manager";
