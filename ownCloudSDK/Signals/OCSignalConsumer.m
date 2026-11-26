//
//  OCSignalConsumer.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.09.20.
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

#import "OCAppIdentity.h"
#import "OCSignalConsumer.h"

@implementation OCSignalConsumer

- (instancetype)initWithSignalUUID:(OCSignalUUID)signalUUID runIdentifier:(OCCoreRunIdentifier)runIdentifier deliveryBehaviour:(OCSignalDeliveryBehaviour)deliveryBehaviour handler:(OCSignalHandler)handler
{
	if ((self = [super init]) != nil)
	{
		_uuid = NSUUID.UUID.UUIDString;
		_signalUUID = signalUUID;

		_runIdentifier = runIdentifier;
		_componentIdentifier = OCAppIdentity.sharedAppIdentity.componentIdentifier;

		_deliveryBehaviour = deliveryBehaviour;
		_lastDeliveredSignalRevision = OCSignalRevisionNone;

		_signalHandler = [handler copy];
	}

	return (self);
}


#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
	if ((self = [super init]) != nil)
	{
		_uuid = [coder decodeObjectOfClass:NSString.class forKey:@"uuid"];
		_signalUUID = [coder decodeObjectOfClass:NSString.class forKey:@"signalUUID"];

		_runIdentifier = [coder decodeObjectOfClass:NSUUID.class forKey:@"runIdentifier"];
		_componentIdentifier = [coder decodeObjectOfClass:NSString.class forKey:@"componentIdentifier"];

		_deliveryBehaviour = [coder decodeIntegerForKey:@"deliveryBehaviour"];
		_lastDeliveredSignalRevision = [coder decodeIntegerForKey:@"lastDeliveredSignalRevision"];
	}

	return (self);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
	[coder encodeObject:_uuid forKey:@"uuid"];
	[coder encodeObject:_signalUUID forKey:@"signalUUID"];

	[coder encodeObject:_runIdentifier forKey:@"runIdentifier"];
	[coder encodeObject:_componentIdentifier forKey:@"componentIdentifier"];

	[coder encodeInteger:_deliveryBehaviour forKey:@"deliveryBehaviour"];
	[coder encodeInteger:_lastDeliveredSignalRevision forKey:@"lastDeliveredSignalRevision"];
}

@end
