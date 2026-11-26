//
//  OCBookmark+DBMigration.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 22.03.21.
//  Copyright © 2021 ownCloud GmbH. All rights reserved.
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

#import "OCBookmark.h"

typedef void(^OCBookmarkStatusHandler)(NSError * _Nullable error, NSProgress * _Nullable progress);

NS_ASSUME_NONNULL_BEGIN

@interface OCBookmark (DBMigration)

@property(readonly,nonatomic) BOOL needsDatabaseUpgrade; //!< Returns YES if the database of the bookmark needs to be updated.
@property(readonly,nonatomic) BOOL needsHostUpdate; //!< Returns YES if the database of the bookmark is newer than the SDKs version.

- (void)upgradeDatabaseWithStatusHandler:(OCBookmarkStatusHandler)statusHandler; //!< Upgrades the database to the latest schemes and notifies the statusHandler. Done when nil is passed as progress.

@end

NS_ASSUME_NONNULL_END
