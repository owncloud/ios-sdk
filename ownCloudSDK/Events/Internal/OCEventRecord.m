//
//  OCEventRecord.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 04.09.19.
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

#import "OCEventRecord.h"

@implementation OCEventRecord

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_processSession = OCProcessManager.sharedProcessManager.processSession;
	}

	return (self);
}

- (instancetype)initWithEvent:(OCEvent *)event syncRecordID:(OCSyncRecordID)syncRecordID
{
	if ((self = [self init]) != nil)
	{
		_event = event;
		_syncRecordID = syncRecordID;
	}

	return (self);
}

#pragma mark - Secure coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (instancetype)initWithCoder:(NSCoder *)decoder
{
	if ((self = [super init]) != nil)
	{
		_event = [decoder decodeObjectOfClass:[OCEvent class] forKey:@"event"];
		_processSession = [decoder decodeObjectOfClass:[OCProcessSession class] forKey:@"processSession"];
		_syncRecordID = [decoder decodeObjectOfClass:[NSNumber class] forKey:@"syncRecordID"];
	}

	return (self);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
	[coder encodeObject:_event forKey:@"event"];
	[coder encodeObject:_processSession forKey:@"processSession"];
	[coder encodeObject:_syncRecordID forKey:@"syncRecordID"];
}

@end
