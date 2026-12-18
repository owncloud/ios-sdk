//
//  OCRecipientSearchController.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 13.03.19.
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

#import "OCRecipientSearchController.h"
#import "OCRateLimiter.h"
#import "OCCore+Internal.h"
#import "OCMacros.h"
#import "OCDataSourceArray.h"
#import "OCIdentity+DataItem.h"

@implementation OCRecipientSearchController
{
	OCRateLimiter *_rateLimiter;
	OCItemType _itemType;
	NSUInteger _activeRetrievalCounter;

	OCDataSourceArray *_recipientsDataSource;

	NSUInteger _lastSearchID;
	NSUInteger _searchIDCounter;
}

- (instancetype)initWithCore:(OCCore *)core item:(nonnull OCItem *)item
{
	if ((self = [self init]) != nil)
	{
		_core = core;

		_itemType = item.type;
		_rateLimiter = [[OCRateLimiter alloc] initWithMinimumTime:0.5];
		_maximumResultCount = 50;
		_minimumSearchTermLength = 0;
	}

	return (self);
}

- (void)setSearchTerm:(NSString *)searchTerm
{
	if (OCNANotEqual(searchTerm, _searchTerm))
	{
		_searchTerm = searchTerm;

		if ([_searchTerm length] >= _minimumSearchTermLength)
		{
			[self search];
		}
	}
}

- (void)setShareTypes:(NSArray<OCShareTypeID> *)shareTypes
{
	_shareTypes = shareTypes;

	[self search];
}

- (void)setIsWaitingForResults:(BOOL)isWaitingForResults
{
	if (_isWaitingForResults != isWaitingForResults)
	{
		_isWaitingForResults = isWaitingForResults;

		if ((_delegate!=nil) && [_delegate respondsToSelector:@selector(searchController:isWaitingForResults:)])
		{
			[_delegate searchController:self isWaitingForResults:_isWaitingForResults];
		}
	}
}

- (void)search
{
	[_rateLimiter runRateLimitedBlock:^{
		[self _search];
	}];
}

- (void)_search
{
	OCCore *core;

	if ((core = _core) != nil)
	{
		NSUInteger searchID;

		@synchronized(self)
		{
			_activeRetrievalCounter++;

			if (_activeRetrievalCounter == 1)
			{
				self.isWaitingForResults = YES;
				[core beginActivity:@"Search for recipients"];
			}

			searchID = _searchIDCounter++;
		}

		[core.connection retrieveRecipientsForItemType:_itemType ofShareType:self.shareTypes searchTerm:self.searchTerm maximumNumberOfRecipients:self.maximumResultCount completionHandler:^(NSError * _Nullable error, NSArray<OCIdentity *> * _Nullable recipients, BOOL complete) {
			OCDataSourceArray *recipientsDataSource = nil;

			@synchronized(self)
			{
				self->_activeRetrievalCounter--;

				if (self->_activeRetrievalCounter == 0)
				{
					self.isWaitingForResults = NO;
					[core endActivity:@"Search for recipients"];
				}

				if (searchID < self->_lastSearchID)
				{
					// Ignore search results that are older than already received search results, so that a "large" search that returns after a subsequent "short" search can't overwrite more recent, more specific results for a different search term
					return;
				}

				self->_lastSearchID = searchID;

				recipientsDataSource = self->_recipientsDataSource;
			}

			self.recipients = recipients;
			[recipientsDataSource setVersionedItems:recipients];

			if ((self.delegate!=nil) && [self.delegate respondsToSelector:@selector(searchControllerHasNewResults:error:)])
			{
				[self.delegate searchControllerHasNewResults:self error:error];
			}
		}];
	}
}

- (OCDataSource *)recipientsDataSource
{
	OCDataSource *recipientsDataSource = nil;

	@synchronized(self)
	{
		if (_recipientsDataSource == nil)
		{
			_recipientsDataSource = [[OCDataSourceArray alloc] initWithItems:self.recipients];
		}

		recipientsDataSource = _recipientsDataSource;
	}

	return (recipientsDataSource);
}

@end
