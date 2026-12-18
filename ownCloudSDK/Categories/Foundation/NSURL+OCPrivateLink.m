//
//  NSURL+OCPrivateLink.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 22.04.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

#import "NSURL+OCPrivateLink.h"
#import "OCCore.h"

@implementation NSURL (OCPrivateLink)

- (OCPrivateLinkFileID)privateLinkFileID
{
	NSArray<NSString *> *pathComponents = nil;
	NSString *privateFileID = nil;

	if ((pathComponents = self.path.pathComponents) != nil)
	{
		if (pathComponents.count > 1)
		{
			if ([[pathComponents objectAtIndex:pathComponents.count-2] isEqual:@"f"])
			{
				privateFileID = pathComponents.lastObject;
			}
		}
	}

	return (privateFileID);
}

- (OCFileIDUniquePrefix)fileIDUniquePrefixFromPrivateLinkInCore:(OCCore *)core isPrefix:(BOOL *)outIsPrefix
{
	// Put any special handling here if the private link fileID
	// is not / no longer identical to FileIDs - or needs conversion
	OCPrivateLinkFileID linkFileID;
	OCFileIDUniquePrefix uniquePrefix = nil;
	BOOL isPrefix = YES;

	if ((linkFileID = self.privateLinkFileID) != nil)
	{
		NSInteger fileIDInt = linkFileID.integerValue;

		if ([[NSString stringWithFormat:@"%lu",fileIDInt] isEqual:linkFileID]) // Fully numeric ID
		{
			uniquePrefix = [NSString stringWithFormat:@"%08lu", fileIDInt]; // Prefix of OC10-style fileIDs (f.ex. 00000090ocxif4l0973a, where "00000090" is the numeric file ID and "ocxif4l0973a" is the host ID)
			isPrefix = YES;
		}
		else if (core.useDrives)
		{
			// ocis-style, non-numeric File ID
			uniquePrefix = linkFileID;
			isPrefix = NO;
		}
	}

	if (outIsPrefix != NULL)
	{
		*outIsPrefix = isPrefix;
	}

	return (uniquePrefix);
}

@end
