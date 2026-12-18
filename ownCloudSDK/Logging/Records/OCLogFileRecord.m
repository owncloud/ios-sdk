//
//  OCLogFileRecord.m
//  ownCloudSDK
//
//  Created by Michael Neuwert on 16.05.2019.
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

#import "OCLogFileRecord.h"
#import <ownCloudSDK/OCAppIdentity.h>

@implementation OCLogFileRecord

@synthesize size=_size;
@synthesize creationDate=_creationDate;

- (instancetype)initWithURL:(NSURL*)url
{
	if ((self = [super init]) != nil)
	{
		_url = url;
		_size = -1;
	}

	return(self);
}

- (NSString*)name
{
	return _url.lastPathComponent;
}

- (int64_t)size
{
	if(_size < 0)
	{
		NSNumber* value;
		[_url getResourceValue:&value forKey:NSURLFileSizeKey error:nil];
		_size = [value longLongValue];
	}

	return _size;
}

- (NSDate*)creationDate
{
	if(_creationDate == nil)
	{
		NSDate *date;
		[_url getResourceValue:&date forKey:NSURLCreationDateKey error:nil];
		_creationDate = date;
	}
	return _creationDate;
}

@end
