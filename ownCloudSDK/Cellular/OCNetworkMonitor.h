//
//  OCNetworkMonitor.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 28.06.20.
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

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface OCNetworkMonitor : NSObject

@property(class,strong,nonatomic,readonly) OCNetworkMonitor *sharedNetworkMonitor;

@property(assign,nonatomic) BOOL active;

@property(assign) BOOL networkAvailable; //!< Network connectivity is available
@property(assign) BOOL isExpensive;	 //!< YES if connectivity is using Cellular (on device or via Personal Hotspot)

@property(assign,nonatomic,readonly) BOOL isCellularConnection; //!< Convenience method wrapping .isExpensive and .networkAvailable. No KVO support for now.
@property(assign,nonatomic,readonly) BOOL isWifiOrEthernetConnection; //! Convenience method wrapping .isExpensive and .networkAvailable. No KVO support for now.

- (void)addNetworkObserver:(id)observer selector:(SEL)aSelector; //!< Convenience method to add an OCNetworkMonitorStatusChangedNotification observer and activate OCNetworkMonitor if the first observer is added and the monitor is not yet active
- (void)removeNetworkObserver:(id)observer; //!< Convenience method to remove an OCNetworkMonitorStatusChangedNotification observer and deactivate OCNetworkMonitor when the last observer was removed and the monitor is active

@end

extern NSNotificationName OCNetworkMonitorStatusChangedNotification;

NS_ASSUME_NONNULL_END
