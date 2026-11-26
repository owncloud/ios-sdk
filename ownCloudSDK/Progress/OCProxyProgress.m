//
//  OCProxyProgress.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 21.02.19.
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

#import <objc/runtime.h>

#import "OCProxyProgress.h"

static NSString *sProxyProgressObserver = @"OCProxyProgress";

#define CLONE_GRANULARITY ((int64_t)100000)

@interface OCProxyProgress ()
{
	NSProgress *_strongClonedProgress;
}

@end

@implementation OCProxyProgress

+ (NSProgress *)cloneProgress:(NSProgress *)progress
{
	OCProxyProgress *proxyProgress = [[self alloc] initWithProgress:progress]; // Setup, wherein proxyProgress becomes a strongly associated object of .clonedProgress

	NSProgress *clonedProgress = proxyProgress.clonedProgress; // Get cloned progress and retain a strong reference on the stack

	proxyProgress->_strongClonedProgress = nil; // Remove strong reference to clonedProgress held by proxyProgress

	return (clonedProgress);
}

#pragma mark - Init & Dealloc
- (instancetype)initWithProgress:(NSProgress *)progress
{
	if ((self = [super init]) != nil)
	{
		_observedProgress = progress;
		_strongClonedProgress = [NSProgress progressWithTotalUnitCount:CLONE_GRANULARITY];
		_clonedProgress = _strongClonedProgress;
		_clonedProgress.cancellationHandler = ^{
			[progress cancel];
		};
		_clonedProgress.pausingHandler = ^{
			[progress pause];
		};
		_clonedProgress.resumingHandler = ^{
			[progress resume];
		};

		objc_setAssociatedObject(_strongClonedProgress, (__bridge void *)sProxyProgressObserver, self, OBJC_ASSOCIATION_RETAIN);

		[self _addObservers];
	}

	return (self);
}

- (void)dealloc
{
	[self _removeObservers];
}

#pragma mark - Add/Remove observers
- (NSArray <NSString *> *)_observedKeyPaths
{
	return (@[ @"totalUnitCount", @"completedUnitCount", @"fractionCompleted", @"indeterminate", @"localizedDescription", @"localizedAdditionalDescription", @"cancellable", @"cancelled", ]);
}

- (void)_addObservers
{
	NSProgress *progress;

	if ((progress = self.observedProgress) != nil)
	{
		for (NSString *keyPath in [self _observedKeyPaths])
		{
			[progress addObserver:self forKeyPath:keyPath options:NSKeyValueObservingOptionInitial context:(__bridge void *)sProxyProgressObserver];
		}
	}
}

- (void)_removeObservers
{
	NSProgress *progress;

	if ((progress = self.observedProgress) != nil)
	{
		for (NSString *keyPath in [self _observedKeyPaths])
		{
			[progress removeObserver:self forKeyPath:keyPath context:(__bridge void *)sProxyProgressObserver];
		}
	}
}

- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary<NSKeyValueChangeKey,id> *)change context:(void *)context
{
	if (context == (__bridge void *)sProxyProgressObserver)
	{
		if (_observedProgress.isIndeterminate)
		{
			_clonedProgress.completedUnitCount = 0;
			_clonedProgress.totalUnitCount = 0;
		}
		else
		{
			_clonedProgress.totalUnitCount = CLONE_GRANULARITY;
			_clonedProgress.completedUnitCount = (int64_t) (_observedProgress.fractionCompleted * ((double)CLONE_GRANULARITY));
		}

		if ([keyPath isEqualToString:@"cancelled"])
		{
			if (!_clonedProgress.cancelled && _observedProgress.cancelled)
			{
				_clonedProgress.cancellationHandler = nil;
				[_clonedProgress cancel];
			}
		}

		if ([keyPath isEqualToString:@"cancellable"] ||
		    [keyPath isEqualToString:@"localizedDescription"] ||
		    [keyPath isEqualToString:@"localizedAdditionalDescription"])
		{
			[_clonedProgress setValue:[_observedProgress valueForKeyPath:keyPath] forKeyPath:keyPath];
		}
		return;
	}

	[super observeValueForKeyPath:keyPath ofObject:object change:change context:context];
}

@end
