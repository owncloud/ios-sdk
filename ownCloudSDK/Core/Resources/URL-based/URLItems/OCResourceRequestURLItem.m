//
//  OCResourceRequestURLItem.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 07.09.22.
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

#import "OCResourceRequestURLItem.h"
#import "OCResource.h"
#import "NSDate+OCDateParser.h"

@implementation OCResourceRequestURLItem

+ (OCResourceVersion)daySpecificVersion
{
	return ([NSDate new].compactUTCStringDateOnly);
}

+ (OCResourceVersion)weekSpecificVersion
{
	NSDateComponents *components = [NSCalendar.autoupdatingCurrentCalendar components:NSCalendarUnitWeekOfYear|NSCalendarUnitYearForWeekOfYear fromDate:[NSDate new]];
	return ([NSString stringWithFormat:@"W%ldY%ld", components.weekOfYear, components.yearForWeekOfYear]);
}

+ (OCResourceVersion)monthSpecificVersion
{
	NSDateComponents *components = [NSCalendar.autoupdatingCurrentCalendar components:NSCalendarUnitWeekOfMonth|NSCalendarUnitYear fromDate:[NSDate new]];
	return ([NSString stringWithFormat:@"M%ldY%ld", components.month, components.year]);
}

+ (OCResourceVersion)yearSpecificVersion
{
	NSDateComponents *components = [NSCalendar.autoupdatingCurrentCalendar components:NSCalendarUnitYear fromDate:[NSDate new]];
	return ([NSString stringWithFormat:@"Y%ld", components.year]);
}

+ (instancetype)requestURLItem:(NSURL *)url identifier:(nullable OCResourceIdentifier)identifier version:(nullable OCResourceVersion)version structureDescription:(nullable OCResourceStructureDescription)structureDescription waitForConnectivity:(BOOL)waitForConnectivity changeHandler:(nullable OCResourceRequestChangeHandler)changeHandler
{
	if (identifier == nil) {
		identifier = url.absoluteString;
	}

	OCResourceRequestURLItem *request = [[self alloc] initWithType:OCResourceTypeURLItem identifier:identifier];

	request.version = version;
	request.structureDescription = structureDescription;

	request.reference = url;

	request.waitForConnectivity = waitForConnectivity;

	request.changeHandler = changeHandler;

	return (request);
}

- (NSURL *)url
{
	return (self.reference);
}

@end
