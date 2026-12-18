//
//  OCResourceRequestURLItem.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 07.09.22.
//  Copyright © 2022 ownCloud GmbH. All rights reserved.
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

#import <ownCloudSDK/ownCloudSDK.h>

NS_ASSUME_NONNULL_BEGIN

@interface OCResourceRequestURLItem : OCResourceRequest

@property(strong,readonly,nonatomic) NSURL *url;

@property(class,strong,readonly,nonatomic) OCResourceVersion daySpecificVersion;	//!< Generated resource version that changes every day. Can be used to force resource refreshes once every day.
@property(class,strong,readonly,nonatomic) OCResourceVersion weekSpecificVersion;	//!< Generated resource version that changes every week. Can be used to force resource refreshes once every week.
@property(class,strong,readonly,nonatomic) OCResourceVersion monthSpecificVersion;	//!< Generated resource version that changes every month. Can be used to force resource refreshes once every month.
@property(class,strong,readonly,nonatomic) OCResourceVersion yearSpecificVersion;	//!< Generated resource version that changes every year. Can be used to force resource refreshes once every year.

+ (instancetype)requestURLItem:(NSURL *)url identifier:(nullable OCResourceIdentifier)identifier version:(nullable OCResourceVersion)version structureDescription:(nullable OCResourceStructureDescription)structureDescription waitForConnectivity:(BOOL)waitForConnectivity changeHandler:(nullable OCResourceRequestChangeHandler)changeHandler;

@end

NS_ASSUME_NONNULL_END
