//
//  OCSQLiteQuery.h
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
#import "OCSQLiteDB.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCSQLiteQuery : NSObject

@property(strong) NSString *sqlQuery;

@property(strong) NSArray <id<NSObject>> *parameters;
@property(strong) NSDictionary <NSString *, id<NSObject>> *namedParameters;

@property(copy) OCSQLiteDBResultHandler resultHandler;

#pragma mark - Queries
+ (nullable instancetype)query:(OCSQLiteQueryString)sqlQuery withParameters:(nullable NSArray <id<NSObject>> *)parameters resultHandler:(nullable OCSQLiteDBResultHandler)resultHandler;
+ (nullable instancetype)query:(OCSQLiteQueryString)sqlQuery withNamedParameters:(nullable NSDictionary <NSString *, id<NSObject>> *)parameters resultHandler:(nullable OCSQLiteDBResultHandler)resultHandler;
+ (nullable instancetype)query:(OCSQLiteQueryString)sqlQuery resultHandler:(nullable OCSQLiteDBResultHandler)resultHandler;

#pragma mark - SELECT query builder
+ (nullable instancetype)querySelectingColumns:(nullable NSArray<NSString *> *)columnNames fromTable:(NSString *)tableName where:(nullable NSDictionary <NSString *, id<NSObject>> *)matchValues orderBy:(nullable NSString *)orderBy limit:(nullable NSString *)limit resultHandler:(OCSQLiteDBResultHandler)resultHandler;
+ (nullable instancetype)querySelectingColumns:(nullable NSArray<NSString *> *)columnNames fromTable:(NSString *)tableName where:(nullable NSDictionary <NSString *, id<NSObject>> *)matchValues resultHandler:(OCSQLiteDBResultHandler)resultHandler;
+ (nullable instancetype)querySelectingColumns:(nullable NSArray<NSString *> *)columnNames fromTable:(NSString *)tableName where:(nullable NSDictionary <NSString *, id<NSObject>> *)matchValues orderBy:(nullable NSString *)orderBy resultHandler:(OCSQLiteDBResultHandler)resultHandler;

#pragma mark - INSERT query builder
+ (nullable instancetype)queryInsertingIntoTable:(NSString *)tableName rowValues:(NSDictionary <NSString *, id<NSObject>> *)rowValues resultHandler:(nullable OCSQLiteDBInsertionHandler)resultHandler;
+ (nullable instancetype)queryInsertingOrReplacingIntoTable:(NSString *)tableName rowValues:(NSDictionary <NSString *, id<NSObject>> *)rowValues resultHandler:(OCSQLiteDBInsertionHandler)resultHandler;

#pragma mark - UPDATE query builder
+ (nullable instancetype)queryUpdatingRowsWhere:(NSDictionary <NSString *, id<NSObject>> *)matchValues inTable:(NSString *)tableName withRowValues:(NSDictionary <NSString *, id<NSObject>> *)rowValues completionHandler:(nullable OCSQLiteDBCompletionHandler)completionHandler;
+ (nullable instancetype)queryUpdatingRowWithID:(NSNumber *)rowID inTable:(NSString *)tableName withRowValues:(NSDictionary <NSString *, id<NSObject>> *)rowValues completionHandler:(nullable OCSQLiteDBCompletionHandler)completionHandler;

#pragma mark - DELETE query builder
+ (nullable instancetype)queryDeletingRowsWhere:(NSDictionary <NSString *, id<NSObject>> *)matchValues fromTable:(NSString *)tableName completionHandler:(nullable OCSQLiteDBCompletionHandler)completionHandler;
+ (nullable instancetype)queryDeletingRowWithID:(NSNumber *)rowID fromTable:(NSString *)tableName completionHandler:(nullable OCSQLiteDBCompletionHandler)completionHandler;

#pragma mark - Cancellation
@property(assign) BOOL cancelled;

- (BOOL)cancel;

@end

NS_ASSUME_NONNULL_END

#define OCSQLiteNullProtect(object) (((object)!=nil) ? (object) : NSNull.null)
#define OCSQLiteNullResolved(object) ([(object) isKindOfClass:[NSNull class]] ? nil : (object))
