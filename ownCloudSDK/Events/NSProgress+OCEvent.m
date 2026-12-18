//
//  NSProgress+OCEvent.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.02.18.
//  Copyright © 2018 ownCloud GmbH. All rights reserved.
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

#import "NSProgress+OCEvent.h"

@implementation NSProgress (OCEvent)

- (OCEventType)eventType
{
	return ([self.userInfo[@"_eventType"] unsignedIntegerValue]);
}

- (void)setEventType:(OCEventType)eventType
{
	[self setUserInfoObject:@(eventType) forKey:@"_eventType"];
}

- (OCFileID)fileID
{
	return (self.userInfo[@"_fileID"]);
}

- (void)setFileID:(OCFileID)fileID
{
	[self setUserInfoObject:fileID forKey:@"_fileID"];
}

- (OCLocalID)localID
{
	return (self.userInfo[@"_localID"]);
}

- (void)setLocalID:(OCLocalID)localID
{
	[self setUserInfoObject:localID forKey:@"_localID"];
}

@end
