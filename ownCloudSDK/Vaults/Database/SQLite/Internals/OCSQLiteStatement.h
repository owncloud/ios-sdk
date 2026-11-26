//
//  OCSQLiteStatement.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.03.18.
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
#import <sqlite3.h>

@class OCSQLiteDB;
@class OCSQLiteStatement;

NS_ASSUME_NONNULL_BEGIN

typedef BOOL(^OCSQLiteStatementCanceller)(OCSQLiteStatement *statement);

@interface OCSQLiteStatement : NSObject
{
	__weak OCSQLiteDB *_database;
	sqlite3_stmt *_sqlStatement;
	NSMutableArray <NSString *> *_parameterNamesByIndex;

	NSString *_query;

	BOOL _isClaimed;
	NSUInteger _claimedCounter;
}

@property(readonly,nonatomic) sqlite3_stmt *sqlStatement;

@property(readonly,weak) OCSQLiteDB *database;

@property(strong) NSString *query;

@property(readonly) NSTimeInterval lastUsed;
@property(assign) BOOL isClaimed;

@property(copy,nullable) OCSQLiteStatementCanceller canceller;

- (instancetype)initWithSQLStatement:(sqlite3_stmt *)sqlStatement database:(OCSQLiteDB *)database;
+ (nullable instancetype)statementFromQuery:(NSString *)query database:(OCSQLiteDB *)database error:(NSError **)outError;

#pragma mark - Binding values
- (void)bindParameterValue:(id)value atIndex:(int)paramIdx;

- (void)bindParametersFromDictionary:(NSDictionary *)parameterDictionary;
- (void)bindParameters:(NSArray <id<NSObject>> *)values;

#pragma mark - Claims
- (void)claim;
- (void)dropClaim;

#pragma mark - Resetting
- (void)reset;

#pragma mark - Cancellation
- (BOOL)cancel;

#pragma mark - Release
- (void)releaseSQLObjects;

@end

NS_ASSUME_NONNULL_END
