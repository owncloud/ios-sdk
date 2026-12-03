//
//  OCIdentity+GraphAPI.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 16.12.24.
//  Copyright © 2024 ownCloud GmbH. All rights reserved.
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

#import "OCIdentity+GraphAPI.h"
#import "GASharePointIdentitySet.h"
#import "GAIdentitySet.h"
#import "GAIdentity.h"
#import "GADriveRecipient.h"

@implementation OCIdentity (GraphAPI)

+ (instancetype)identityFromGAIdentitySet:(GAIdentitySet *)identitySet
{
	if (identitySet.user != nil)
	{
		return ([OCIdentity identityWithUser:[OCUser userWithGraphIdentity:identitySet.user]]);
	}

	if (identitySet.group != nil)
	{
		return ([OCIdentity identityWithGroup:[OCGroup groupWithGraphIdentity:identitySet.group]]);
	}

	return (nil);
}

+ (instancetype)identityFromGASharePointIdentitySet:(GASharePointIdentitySet *)identitySet
{
	if (identitySet.user != nil)
	{
		return ([OCIdentity identityWithUser:[OCUser userWithGraphIdentity:identitySet.user]]);
	}

	if (identitySet.group != nil)
	{
		return ([OCIdentity identityWithGroup:[OCGroup groupWithGraphIdentity:identitySet.group]]);
	}

	return (nil);
}

- (GAIdentitySet *)gaIdentitySet
{
	GAIdentitySet *identitySet = [GAIdentitySet new];
	identitySet.user = (self.user != nil) ? self.user.gaIdentity : nil;
	identitySet.group = (self.group != nil) ? self.group.gaIdentity : nil;
	return (identitySet);
}

- (GAIdentity *)gaIdentity
{
	switch (self.type)
	{
		case OCIdentityTypeUser:
			return (self.user.gaIdentity);
		break;

		case OCIdentityTypeGroup:
			return (self.group.gaIdentity);
		break;

		default:
			return (nil);
		break;
	}
}

- (GADriveRecipient *)gaDriveRecipient
{
	GADriveRecipient *driveRecipient = [GADriveRecipient new];
	driveRecipient.objectId = self.identifier;

	switch (self.type)
	{
		case OCIdentityTypeUser:
			driveRecipient.libreGraphRecipientType = @"user";
		break;

		case OCIdentityTypeGroup:
			driveRecipient.libreGraphRecipientType = @"group";
		break;
	}

	return (driveRecipient);
}

@end
