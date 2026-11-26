//
//  OCDatabase+Schemas.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 02.05.18.
//  Copyright © 2018 ownCloud GmbH. All rights reserved.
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

#import "OCDatabase.h"

@interface OCDatabase (Schemas)

#pragma mark - Schemas
- (void)addSchemas;

@end

extern OCDatabaseTableName OCDatabaseTableNameMetaData;
extern OCDatabaseTableName OCDatabaseTableNameSyncJournal;
extern OCDatabaseTableName OCDatabaseTableNameSyncLanes;
extern OCDatabaseTableName OCDatabaseTableNameUpdateJobs;
extern OCDatabaseTableName OCDatabaseTableNameThumbnails;
extern OCDatabaseTableName OCDatabaseTableNameResources;
extern OCDatabaseTableName OCDatabaseTableNameCounters;
extern OCDatabaseTableName OCDatabaseTableNameEvents;
extern OCDatabaseTableName OCDatabaseTableNameItemPolicies;
