//
//  OCSQLiteCollationLocalized.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 22.11.21.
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

#import "OCSQLiteCollationLocalized.h"

@implementation OCSQLiteCollationLocalized

+ (NSComparator)sortComparator
{
	static NSComparator sortComparator;
	static dispatch_once_t onceToken;

	dispatch_once(&onceToken, ^{
		sortComparator =  [^(NSString *string1, NSString *string2) {
			return ([string1 localizedStandardCompare:string2]);
		} copy];
	});

	return (sortComparator);
}

- (OCSQLiteCollationName)name
{
	return (OCSQLiteCollationNameLocalized);
}

- (NSComparisonResult)compare:(NSString *)string1 with:(NSString *)string2
{
	return ([string1 localizedStandardCompare:string2]);
}

@end

OCSQLiteCollationName OCSQLiteCollationNameLocalized = @"OCLOCALIZED";
