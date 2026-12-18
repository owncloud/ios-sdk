//
//  NSDictionary+OCFormEncoding.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 19.09.22.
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

#import "NSDictionary+OCFormEncoding.h"

@implementation NSDictionary (OCFormEncoding)

- (nullable NSData *)urlFormEncodedData
{
	// Encode dictionary as parameters for POST / PUT HTTP request body data
	NSMutableArray <NSURLQueryItem *> *queryItems = [NSMutableArray array];
	NSURLComponents *urlComponents = [[NSURLComponents alloc] init];

	[self enumerateKeysAndObjectsUsingBlock:^(NSString *name, NSString *value, BOOL * _Nonnull stop) {
		[queryItems addObject:[NSURLQueryItem queryItemWithName:name value:value]];
	}];

	urlComponents.queryItems = queryItems;

	NSString *encodedString = urlComponents.percentEncodedQuery;
	// NSURLComponents.percentEncodedQuery will NOT
	// - escape "+" as "%2B" because Apple argues that's not what's in the standard and causes issues with normalization (source: http://www.openradar.me/24076063)
	encodedString = [encodedString stringByReplacingOccurrencesOfString:@"+" withString:@"%2B"];
	// - escape ";" as "%3B" (seen under iOS 17.0.1)
	encodedString = [encodedString stringByReplacingOccurrencesOfString:@";" withString:@"%3B"];

	return ([encodedString dataUsingEncoding:NSUTF8StringEncoding]);
}

@end
