//
//  OCCoreNetworkMonitorSignalProvider.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 10.01.19.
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

#import <Network/Network.h>

#import "OCCoreNetworkMonitorSignalProvider.h"
#import "OCMacros.h"
#import "OCConnection.h"
#import "OCNetworkMonitor.h"
#import "OCCellularManager.h"

@interface OCCoreNetworkMonitorSignalProvider ()
{
	BOOL _listeningForChangesAndUpdates;
}

@end

@implementation OCCoreNetworkMonitorSignalProvider

- (instancetype)init
{
	return ([super initWithSignal:OCCoreConnectionStatusSignalReachable initialState:OCCoreConnectionStatusSignalStateFalse stateProvider:nil]);
}

#pragma mark - Update state
- (void)_updateState:(nullable NSNotification *)notification
{
	OCNetworkMonitor *networkMonitor = OCNetworkMonitor.sharedNetworkMonitor;

	if (networkMonitor != nil)
	{
		NSString *shortDescription = nil;
		OCCoreConnectionStatusSignalState state;

		if (networkMonitor.networkAvailable)
		{
			// Network is available
			if (networkMonitor.isExpensive)
			{
				// Network is expensive (f.ex. cellular)
				if (!OCConnection.allowCellular || // MDM setting
				    ![[OCCellularManager.sharedManager switchWithIdentifier:OCCellularSwitchIdentifierMain] allowsTransferOfSize:1]) // Main cellular switch
				{
					// Cellular is not allowed -> indicate network is unavailable
					shortDescription = OCLocalizedString(@"Offline (no WiFi connection)",nil);
					state = OCCoreConnectionStatusSignalStateFalse;
				}
				else
				{
					// Cellular is allowed -> indicate network is available
					state = OCCoreConnectionStatusSignalStateTrue;
				}
			}
			else
			{
				// WiFi network available
				state = OCCoreConnectionStatusSignalStateTrue;
			}
		}
		else
		{
			// No network available
			state = OCCoreConnectionStatusSignalStateFalse;
		}

		self.shortDescription = shortDescription;
		self.state = state;

		OCTLogDebug(@[@"NetworkAvailability"], @"Reachable signal changed to %lu (%@)", (unsigned long)state, shortDescription);
	}
}

#pragma mark - Events
- (void)providerWillBeAdded
{
	if (!_listeningForChangesAndUpdates)
	{
		_listeningForChangesAndUpdates = YES;

		// Listen for network monitor updates
		[OCNetworkMonitor.sharedNetworkMonitor addNetworkObserver:self selector:@selector(_updateState:)];

		// Listen for cellular settings changes
		[NSNotificationCenter.defaultCenter addObserver:self selector:@selector(_updateState:) name:OCCellularSwitchUpdatedNotification object:nil];

		// Initialize state
		[self _updateState:nil];
	}
}

- (void)providerWasRemoved
{
	if (_listeningForChangesAndUpdates)
	{
		_listeningForChangesAndUpdates = NO;

		// Stop listening for cellular settings changes
		[NSNotificationCenter.defaultCenter removeObserver:self name:OCCellularSwitchUpdatedNotification object:nil];

		// Stop listening for network monitor updates
		[OCNetworkMonitor.sharedNetworkMonitor removeNetworkObserver:self];
	}
}

@end
