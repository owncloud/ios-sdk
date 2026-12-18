//
//  OCShareQuery+Internal.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 13.03.19.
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

#import "OCShareQuery.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCShareQuery (Internal)

- (void)_updateWithRetrievedShares:(NSArray <OCShare *> *)newShares allowedPermissionActions:(nullable NSArray<OCShareActionID> *)allowedPermissionActions allowedRoles:(nullable NSArray<OCShareRole *> *)allowedRoles forItem:(OCItem *)item scope:(OCShareScope)scope; //!< Replaces the internal array of shares with the provided shares if item and scope match.

- (void)_updateWithAddedShare:(nullable OCShare *)addedShare updatedShare:(nullable OCShare *)updatedShare removedShare:(nullable OCShare *)removedShare; //!< May only be called from OCCore.createShare/.updateShare/.deleteShare.

@end

NS_ASSUME_NONNULL_END
