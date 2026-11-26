//
//  OCCoreDirectoryUpdateJob.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.05.19.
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

#import "OCCoreDirectoryUpdateJob.h"

@implementation OCCoreDirectoryUpdateJob

+ (instancetype)withLocation:(OCLocation *)location
{
	OCCoreDirectoryUpdateJob *updateScanPath = [OCCoreDirectoryUpdateJob new];

	updateScanPath.location = location;

	return (updateScanPath);
}

- (NSSet<OCCoreDirectoryUpdateJobID> *)representedJobIDs
{
	@synchronized(self)
	{
		if ((_representedJobIDs == nil) && (_identifier != nil))
		{
			_representedJobIDs = [NSSet setWithObject:_identifier];
		}
	}

	return (_representedJobIDs);
}

- (void)addRepresentedJobID:(OCCoreDirectoryUpdateJobID)jobID
{
	if (jobID == nil) { return; }

	@synchronized(self)
	{
		NSSet<OCCoreDirectoryUpdateJobID> *representedJobIDs = self.representedJobIDs;

		if (representedJobIDs != nil)
		{
			_representedJobIDs = [representedJobIDs setByAddingObject:jobID];
		}
		else
		{
			_representedJobIDs = [NSSet setWithObject:jobID];
		}
	}
}

- (BOOL)isForQuery
{
	return (_identifier == nil);
}

#pragma mark - Description
- (NSString *)description
{
	return ([NSString stringWithFormat:@"<%@: %p, jobID: %@, location: %@, isForQuery: %d, representedJobIDs: %@>", NSStringFromClass(self.class), self, _identifier, _location, self.isForQuery, self.representedJobIDs]);
}

@end
