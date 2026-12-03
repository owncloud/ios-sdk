//
//  OCShareAction.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 17.12.24.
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

#import <Foundation/Foundation.h>
#import "OCShareTypes.h"

NS_ASSUME_NONNULL_BEGIN

extern OCShareActionID OCShareActionIDCreateUpload;
extern OCShareActionID OCShareActionIDCreatePermissions;
extern OCShareActionID OCShareActionIDCreateChildren;
extern OCShareActionID OCShareActionIDReadBasic;
extern OCShareActionID OCShareActionIDReadPath;
extern OCShareActionID OCShareActionIDReadQuota;
extern OCShareActionID OCShareActionIDReadContent;
extern OCShareActionID OCShareActionIDReadChildren;
extern OCShareActionID OCShareActionIDReadDeleted;
extern OCShareActionID OCShareActionIDReadPermissions;
extern OCShareActionID OCShareActionIDReadVersions;
extern OCShareActionID OCShareActionIDUpdatePath;
extern OCShareActionID OCShareActionIDUpdateDeleted;
extern OCShareActionID OCShareActionIDUpdatePermissions;
extern OCShareActionID OCShareActionIDUpdateVersions;
extern OCShareActionID OCShareActionIDDeleteStandard;
extern OCShareActionID OCShareActionIDDeleteDeleted;
extern OCShareActionID OCShareActionIDDeletePermissions;

NS_ASSUME_NONNULL_END
