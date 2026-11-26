//
//  OCResourceSource.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.02.21.
//  Copyright © 2021 ownCloud GmbH. All rights reserved.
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

#import "OCResourceSource.h"
#import "NSError+OCError.h"
#import "OCCore.h"
#import "OCCore+Internal.h"
#import "OCMacros.h"

@implementation OCResourceSource

- (instancetype)initWithCore:(OCCore *)core
{
	if ((self = [super init]) != nil)
	{
		_core = core;
		_eventHandlerIdentifier = [NSString stringWithFormat:@"%@-%@-%@", NSStringFromClass(self.class), self.identifier, core.bookmark.uuidString];
	}

	return (self);
}

- (OCResourceSourcePriority)priorityForType:(OCResourceType)type
{
	return (OCResourceSourcePriorityNone);
}

- (OCResourceQuality)qualityForRequest:(OCResourceRequest *)request
{
	return (OCResourceQualityNone);
}

- (void)provideResourceForRequest:(OCResourceRequest *)request resultHandler:(OCResourceSourceResultHandler)resultHandler
{
	if (resultHandler != nil)
	{
		resultHandler(OCError(OCErrorFeatureNotImplemented), nil);
	}
}

#pragma mark - Event handling integration
- (BOOL)shouldRegisterEventHandler
{
	return (NO);
}

- (void)registerEventHandler
{
	[OCEvent registerEventHandler:self forIdentifier:self.eventHandlerIdentifier];
}

- (void)unregisterEventHandler
{
	[OCEvent registerEventHandler:nil forIdentifier:self.eventHandlerIdentifier];
}

- (void)handleEvent:(OCEvent *)event sender:(id)sender
{
	NSString *eventActivityString = [[NSString alloc] initWithFormat:@"Handling event %@ (resource source)", event];

	[self.core beginActivity:eventActivityString];

	NSString *selectorName;

	if ((selectorName = OCTypedCast(event.userInfo[OCEventUserInfoKeySelector], NSString)) != nil)
	{
		// Selector specified -> route event directly to selector
		SEL eventHandlingSelector;

		if ((eventHandlingSelector = NSSelectorFromString(selectorName)) != NULL)
		{
			// Below is identical to [self performSelector:eventHandlingSelector withObject:event withObject:sender], but in an ARC-friendly manner.
			void (*impFunction)(id, SEL, OCEvent *, id) = (void *)[((NSObject *)self) methodForSelector:eventHandlingSelector];

			[self.core queueBlock:^{
				if (impFunction != NULL)
				{
					impFunction(self, eventHandlingSelector, event, sender);
				}

				[self.core endActivity:eventActivityString];
			}];
		}
	}
	else
	{
		OCTLogError(@[@"ResMan"], @"Unroutable resource source event: %@", event);
	}
}

@end
