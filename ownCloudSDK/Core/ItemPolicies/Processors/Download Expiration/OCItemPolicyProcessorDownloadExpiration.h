//
//  OCItemPolicyProcessorDownloadExpiration.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.07.19.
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

#import "OCItemPolicyProcessor.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCItemPolicyProcessorDownloadExpiration : OCItemPolicyProcessor

@property(readonly,nonatomic,class,strong) NSNumber *freeDiskSpace;
@property(readonly,nonatomic,class,strong) NSNumber *totalCapacity;

- (instancetype)initWithCore:(OCCore *)core;

@property(readonly,nonatomic,assign) UInt64 minimumTimeSinceLastUsage;	//!< Minimum number of seconds to keep local copies around after they were last used. A value of 0 turns off this feature.

// @property(readonly,nonatomic,assign) UInt64 permanentLocalCopyQuota;	//!< Permanent quota for keeping local copies of files that would otherwise be removed. A value of 0 turns off this feature.
//
// @property(readonly,nonatomic,assign) UInt64 minimumFreeDiskSpace;	//!< Minimum number of bytes to keep free on the device. If non-zero: if .permanentLocalCopyQuota is zero, allows filling up the space until htting the free device space limit. If .permanentLocalCopyQuota is non-zero, will reduce .permanentLocalCopyQuota if the free space is less than .minimumFreeDiskSpace.

@end

extern OCItemPolicyKind OCItemPolicyKindDownloadExpiration;

extern OCClassSettingsKey OCClassSettingsKeyItemPolicyLocalCopyExpirationEnabled;
extern OCClassSettingsKey OCClassSettingsKeyItemPolicyLocalCopyExpiration;

NS_ASSUME_NONNULL_END
