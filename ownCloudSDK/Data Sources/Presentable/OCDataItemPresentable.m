//
//  OCDataItemPresentable.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 28.03.22.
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

#import "OCDataItemPresentable.h"
#import "NSError+OCError.h"

@implementation OCDataItemPresentable

- (instancetype)init
{
	return (nil);
}

- (instancetype)initWithReference:(OCDataItemReference)reference originalDataItemType:(OCDataItemType)originalDataItemType version:(OCDataItemVersion)dataItemVersion
{
	if ((self = [super init]) != nil)
	{
		_dataItemReference = reference;
		_originalDataItemType = originalDataItemType;
		_dataItemVersion = dataItemVersion;
	}

	return (self);
}

- (instancetype)initWithItem:(id<OCDataItem>)item
{
	if ((self = [super init]) != nil)
	{
		_originalDataItemType = item.dataItemType;
		_dataItemReference = item.dataItemReference;

		if ([item conformsToProtocol:@protocol(OCDataItemVersioning)])
		{
			_dataItemVersion = ((id<OCDataItemVersioning>)item).dataItemVersion;
		}
	}

	return (self);
}

- (OCDataItemType)dataItemType
{
	return (OCDataItemTypePresentable);
}

- (nullable OCResourceRequest *)provideResourceRequest:(OCDataItemPresentableResource)presentableResource withOptions:(nullable OCDataViewOptions)options error:(NSError * _Nullable * _Nullable)outError
{
	if (presentableResource != nil)
	{
		OCDataItemPresentableResourceRequestProvider requestProvider;

		if (![_availableResources containsObject:presentableResource])
		{
			// Resource is not available
			return(nil);
		}

		if ((requestProvider = self.resourceRequestProvider) != nil)
		{
			// Provide resource
			return (requestProvider(self, presentableResource, options, outError));
		}
	}

	// No resource request provider or no resource provided
	return (nil);
}

- (BOOL)respondsToSelector:(SEL)selector
{
	if (selector == @selector(hasChildrenUsingSource:))
	{
		return (_hasChildrenProvider != nil);
	}

	if (selector == @selector(dataSourceForChildrenUsingSource:))
	{
		return (_childrenDataSourceProvider != nil);
	}

	return ([super respondsToSelector:selector]);
}

- (BOOL)hasChildrenUsingSource:(OCDataSource *)source
{
	if (_hasChildrenProvider != nil)
	{
		return (_hasChildrenProvider(source, self));
	}

	if (_childrenDataSourceProvider != nil)
	{
		return (YES);
	}

	return (NO);
}

- (nullable OCDataSource *)dataSourceForChildrenUsingSource:(OCDataSource *)source
{
	if (_childrenDataSourceProvider != nil)
	{
		return (_childrenDataSourceProvider(source, self));
	}

	return (nil);
}

@end

OCDataItemPresentableResource OCDataItemPresentableResourceCoverImage = @"coverImage";
OCDataItemPresentableResource OCDataItemPresentableResourceCoverDescription = @"coverDescription";
