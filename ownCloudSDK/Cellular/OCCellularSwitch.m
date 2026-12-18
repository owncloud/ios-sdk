//
//  OCCellularSwitch.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 20.05.20.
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

#import "OCCellularSwitch.h"
#import "OCAppIdentity.h"
#import "OCCellularManager.h"
#import "OCConnection.h"

@implementation OCCellularSwitch

@synthesize maximumTransferSize = _maximumTransferSize;

- (instancetype)initWithIdentifier:(OCCellularSwitchIdentifier)identifier localizedName:(nullable NSString *)localizedName prefsKey:(nullable NSString *)prefsKey defaultValue:(BOOL)defaultAllowed maximumTransferSize:(NSUInteger)maximumTransferSize
{
	if ((self = [super init]) != nil)
	{
		_identifier = identifier;
		_localizedName = localizedName;
		_prefsKey = prefsKey;
		_allowed = defaultAllowed;
		_maximumTransferSize = maximumTransferSize;
	}

	return (self);
}

- (instancetype)initWithIdentifier:(OCCellularSwitchIdentifier)identifier localizedName:(nullable NSString *)localizedName defaultValue:(BOOL)defaultAllowed maximumTransferSize:(NSUInteger)maximumTransferSize
{
	return ([self initWithIdentifier:identifier localizedName:localizedName prefsKey:[@"cellular-access:" stringByAppendingString:identifier] defaultValue:defaultAllowed maximumTransferSize:maximumTransferSize]);
}

- (BOOL)allowed
{
	if (_prefsKey != nil)
	{
		NSNumber *allowedNumber;

		if ((allowedNumber = [OCAppIdentity.sharedAppIdentity.userDefaults objectForKey:_prefsKey]) != nil)
		{
			return (allowedNumber.boolValue);
		}
	}

	return (_allowed);
}

- (void)setAllowed:(BOOL)allowed
{
	_allowed = allowed;

	if (_prefsKey != nil)
	{
		[OCAppIdentity.sharedAppIdentity.userDefaults setObject:@(allowed) forKey:_prefsKey];
	}

	[NSNotificationCenter.defaultCenter postNotificationName:OCCellularSwitchUpdatedNotification object:self];
}

- (NSUInteger)maximumTransferSize
{
	if (_prefsKey != nil)
	{
		NSNumber *allowedNumber;

		if ((allowedNumber = [OCAppIdentity.sharedAppIdentity.userDefaults objectForKey:[_prefsKey stringByAppendingString:@":max-size"]]) != nil)
		{
			return (allowedNumber.unsignedIntegerValue);
		}
	}

	return (_maximumTransferSize);
}

- (void)setMaximumTransferSize:(NSUInteger)maximumTransferSize
{
	_maximumTransferSize = maximumTransferSize;

	if (_prefsKey != nil)
	{
		[OCAppIdentity.sharedAppIdentity.userDefaults setObject:@(maximumTransferSize) forKey:[_prefsKey stringByAppendingString:@":max-size"]];
	}

	[NSNotificationCenter.defaultCenter postNotificationName:OCCellularSwitchUpdatedNotification object:self];
}

- (BOOL)allowsTransferOfSize:(NSUInteger)transferSize
{
	if (self.allowed && OCConnection.allowCellular)
	{
		NSUInteger maxTransferSize = self.maximumTransferSize;

		return ((maxTransferSize == 0) || ((maxTransferSize!=0) && (transferSize < maxTransferSize)));
	}

	return (NO);
}

@end

OCCellularSwitchIdentifier OCCellularSwitchIdentifierMain = @"main";
OCCellularSwitchIdentifier OCCellularSwitchIdentifierAvailableOffline = @"available-offline";

NSNotificationName OCCellularSwitchUpdatedNotification = @"OCCellularSwitchUpdated";
