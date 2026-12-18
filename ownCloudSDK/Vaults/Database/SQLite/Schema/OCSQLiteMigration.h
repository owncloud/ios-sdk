//
//  OCSQLiteMigration.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 02.04.18.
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

#import <Foundation/Foundation.h>
#import "OCSQLiteDB.h"
#import "OCLogTag.h"

@class OCSQLiteTableSchema;
@class OCSQLiteDB;

NS_ASSUME_NONNULL_BEGIN

@interface OCSQLiteMigration : NSObject <OCLogTagging>
{
	NSUInteger _appliedSchemas;
}

@property(strong) NSMutableDictionary<NSString *,NSNumber *> *versionsByTableName;

@property(strong) NSMutableArray<OCSQLiteTableSchema *> *applicableSchemas;

@property(nullable,strong) NSProgress *progress;
@property(nullable,strong) NSError *error;

- (void)applySchemasToDatabase:(OCSQLiteDB *)database completionHandler:(nullable OCSQLiteDBCompletionHandler)completionHandler;

@end

NS_ASSUME_NONNULL_END
