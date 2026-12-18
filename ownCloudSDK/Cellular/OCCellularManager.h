//
//  OCCellularManager.h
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

#import <Foundation/Foundation.h>
#import "OCCellularSwitch.h"
#import "OCIPNotificationCenter.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCCellularManager : NSObject

@property(strong,nonatomic,readonly,class) OCCellularManager *sharedManager;

@property(strong,readonly) NSArray<OCCellularSwitch *> *switches;

- (void)registerSwitch:(OCCellularSwitch *)cellularSwitch;
- (void)unregisterSwitch:(OCCellularSwitch *)cellularSwitch;

- (nullable OCCellularSwitch *)switchWithIdentifier:(OCCellularSwitchIdentifier)identifier;

- (BOOL)cellularAccessAllowedFor:(nullable OCCellularSwitchIdentifier)identifier transferSize:(NSUInteger)transferSize; //!< Convenience method merging results for the referenced and global main switches. If you pass nil as identifier, the main switch is used.

- (BOOL)networkAccessAvailableFor:(nullable OCCellularSwitchIdentifier)switchID transferSize:(NSUInteger)transferSize onWifiOnly:(BOOL * _Nullable)outOnWifiOnly; //!< Returns if network access is _currently_ allowed for the respective cellular switch - and (optionally) - if only WiFi should be used. Only pass signals prefixed with OCConnectionSignalCellularSwitchPrefix here!

@end

extern OCIPCNotificationName OCIPCNotificationNameOCCellularSwitchChangedNotification;

NS_ASSUME_NONNULL_END
