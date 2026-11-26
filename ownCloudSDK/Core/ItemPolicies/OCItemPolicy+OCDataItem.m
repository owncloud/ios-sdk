//
//  OCItemPolicy+OCDataItem.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.12.22.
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

#import "OCItemPolicy+OCDataItem.h"
#import "OCDataConverter.h"
#import "OCDataRenderer.h"
#import "OCDataItemPresentable.h"
#import "OCSymbol.h"

@implementation OCItemPolicy (OCDataItem)

#pragma mark - OCDataItem & OCDataItemVersioning
- (OCDataItemType)dataItemType
{
	return (OCDataItemTypeItemPolicy);
}

- (OCDataItemReference)dataItemReference
{
	return ((self.uuid != nil) ? self.uuid : [NSString stringWithFormat:@"%@:%@:%p", self.kind, self.databaseID, self]);
}

- (OCDataItemVersion)dataItemVersion
{
	return ([NSString stringWithFormat:@"%@", self.location.string]);
}

#pragma mark - OCDataConverter for OCDrives
+ (void)load
{
	OCDataConverter *itemPolicyToPresentableConverter;

	itemPolicyToPresentableConverter = [[OCDataConverter alloc] initWithInputType:OCDataItemTypeItemPolicy outputType:OCDataItemTypePresentable conversion:^id _Nullable(OCDataConverter * _Nonnull converter, OCItemPolicy * _Nullable inPolicy, OCDataRenderer * _Nullable renderer, NSError * _Nullable __autoreleasing * _Nullable outError, OCDataViewOptions  _Nullable options) {
		OCDataItemPresentable *presentable = nil;

		if (inPolicy != nil)
		{
			presentable = [[OCDataItemPresentable alloc] initWithItem:inPolicy];
			presentable.title = inPolicy.location.lastPathComponent;
			presentable.subtitle = inPolicy.location.path;
			presentable.image = (inPolicy.location.type == OCLocationTypeFile) ? [OCSymbol iconForSymbolName:@"doc"] : [OCSymbol iconForSymbolName:@"folder"] ;
		}

		return (presentable);
	}];

	[OCDataRenderer.defaultRenderer addConverters:@[
		itemPolicyToPresentableConverter
	]];
}

@end
