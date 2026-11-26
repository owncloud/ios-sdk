//
//  OCSQLiteDB.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.03.18.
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

#import "OCSQLiteResultSet.h"
#import "OCRunLoopThread.h"
#import "OCLogTag.h"
#import "OCBackgroundTask.h"
#import "OCSQLiteCollation.h"

// #define OCSQLITE_RAWLOG_ENABLED 1

@class OCSQLiteDB;
@class OCSQLiteTransaction;
@class OCSQLiteQuery;
@class OCSQLiteTableSchema;

typedef NS_ENUM(int, OCSQLiteOpenFlags)
{
	OCSQLiteOpenFlagsReadOnly = SQLITE_OPEN_READONLY,
	OCSQLiteOpenFlagsReadWrite = SQLITE_OPEN_READWRITE,
	OCSQLiteOpenFlagsCreate = SQLITE_OPEN_CREATE,

	OCSQLiteOpenFlagsDefault = SQLITE_OPEN_READWRITE | SQLITE_OPEN_CREATE
};

typedef NS_ENUM(NSUInteger, OCSQLiteDBError)
{
	OCSQLiteDBErrorAlreadyOpenedInInstance, //!< Instance has already opened file
	OCSQLiteDBErrorDatabaseNotOpened,	//!< SQLite database not opened
	OCSQLiteDBErrorInsufficientParameters,	//!< Insufficient parameters
	OCSQLiteDBErrorQueryCancelled,		//!< The query has been cancelled
	OCSQLiteDBErrorMigrationsNotAllowed	//!< Migrations are not allowed
};

typedef NSString* OCSQLiteJournalMode NS_TYPED_ENUM;

typedef NSString* OCSQLiteQueryString;

NS_ASSUME_NONNULL_BEGIN

typedef void(^OCSQLiteDBCompletionHandler)(OCSQLiteDB *db, NSError * _Nullable error);
typedef void(^OCSQLiteDBResultHandler)(OCSQLiteDB *db, NSError * _Nullable error, OCSQLiteTransaction * _Nullable transaction, OCSQLiteResultSet * _Nullable resultSet);
typedef void(^OCSQLiteDBInsertionHandler)(OCSQLiteDB *db, NSError * _Nullable error, NSNumber * _Nullable rowID);

typedef void(^OCSQLiteDBBusyStatusHandler)(NSProgress * _Nullable progress); //!< Progress status handler for long-lasting operations (like DB migrations), called with nil when done

@interface OCSQLiteDB : NSObject <OCLogTagging>
{
	NSURL *_databaseURL;
	OCRunLoopThread *_sqliteThread;

	OCBackgroundTask *_backgroundTask;
	NSInteger _processingCount;

	NSTimeInterval _maxBusyRetryTimeInterval;
	NSTimeInterval _firstBusyRetryTime;

	BOOL _cacheStatements;
	NSMutableArray<OCSQLiteStatement *> *_cachedStatements;

	NSInteger _transactionNestingLevel;
	NSUInteger _savepointCounter;

	NSMutableArray <OCSQLiteTableSchema *> *_tableSchemas;
	NSMutableDictionary <OCSQLiteCollationName, OCSQLiteCollation *> *_collationsByName;

	NSHashTable<OCSQLiteStatement *> *_liveStatements;

	sqlite3 *_db;
}

@property(class,nonatomic) BOOL allowConcurrentFileAccess; //!< Makes every OCSQLiteDB use a different OCRunLoopThread, so concurrent file access can occur. NO by default. Use this only for implementing concurrency tests.

@property(strong) OCSQLiteJournalMode journalMode; //!< SQLite journaling mode to use (defaults to "delete").

@property(nullable,strong) NSURL *databaseURL;	//!< URL of the SQLite database file. If nil, an in-memory database is used.

@property(assign,nonatomic) NSTimeInterval maxBusyRetryTimeInterval; //!< Amount of time SQLite retries accessing a database before it returns a SQLITE_BUSY error

@property(assign,nonatomic) BOOL cacheStatements; //!< If YES, caches and reuses statements

@property(nullable,readonly,nonatomic) sqlite3 *sqlite3DB;

@property(readonly,nonatomic) BOOL opened;

@property(nullable,strong) NSString *runLoopThreadName; //!< Name of the OCRunLoopThread that's used to back the database. Only set it if you want to share one across several databases.

@property(readonly,nonatomic) BOOL isOnSQLiteThread;

@property(assign) BOOL allowMigrations;
@property(copy,nullable) OCSQLiteDBBusyStatusHandler busyStatusHandler;

#if OCSQLITE_RAWLOG_ENABLED
@property(assign) BOOL logStatements;
#endif /* OCSQLITE_RAWLOG_ENABLED */

#pragma mark - Init
- (instancetype)initWithURL:(nullable NSURL *)sqliteDatabaseFileURL;

#pragma mark - Open & Close
- (void)openWithFlags:(OCSQLiteOpenFlags)flags completionHandler:(nullable OCSQLiteDBCompletionHandler)completionHandler;
- (void)closeWithCompletionHandler:(nullable OCSQLiteDBCompletionHandler)completionHandler;

#pragma mark - Table Schemas
- (void)addTableSchema:(OCSQLiteTableSchema *)schema; //!< Adds a table schema to the database. All schemas must be added prior to calling -applyTableSchemasWithCompletionHandler: the database.
- (void)applyTableSchemasWithCompletionHandler:(nullable OCSQLiteDBCompletionHandler)completionHandler; //!< Applies the table schemas: creates tables that don't yet exist, applies all available upgrades for existing tables
- (void)dropTableSchemas; //!< Drops all table schemas. Useful to save memory after migrations and migration checks have run.

#pragma mark - Execute
- (void)executeQuery:(OCSQLiteQuery *)query; //!< Executes a query. Usually async, but synchronous if called from with in a OCSQLiteTransactionBlock.
- (void)executeTransaction:(OCSQLiteTransaction *)query; //!< Executes a transaction. Usually async, but synchronous if called from with in a OCSQLiteTransactionBlock.
- (void)executeOperation:(NSError * _Nullable(^)(OCSQLiteDB *db))operationBlock completionHandler:(nullable OCSQLiteDBCompletionHandler)completionHandler; //!< Executes a block in the internal context, so all calls to -executeQuery: and -executeTransaction: inside this block will be executed synchronously. Will always be scheduled and not be executed immediately, even if called from the internal context.
- (nullable NSError *)executeOperationSync:(NSError * _Nullable(^)(OCSQLiteDB *db))operationBlock; //!< Executes a block in the internal context synchronously. WARNING: This call may block or deadlock. Use with caution!

#pragma mark - Debug tools
- (void)executeQueryString:(NSString *)queryString; //!< Runs a query and logs the result. Meant to simplify debugging.

#pragma mark - WAL checkpointing
- (void)checkpoint;

#pragma mark - Background task interface
- (void)enterProcessing;
- (void)leaveProcessing;

#pragma mark - Error handling
- (nullable NSError *)lastError;

#pragma mark - Insertion Row ID
- (nullable NSNumber *)lastInsertRowID; //!< Returns the last insert row ID. May only be used within query and transaction completionHandlers. Will return nil otherwise.

#pragma mark - Collations
- (void)registerCollation:(OCSQLiteCollation *)collation;
- (nullable OCSQLiteCollation *)collationForName:(OCSQLiteCollationName)name;

#pragma mark - Miscellaneous
- (void)shrinkMemory; //!< Tells SQLite to release as much memory as it can.
- (void)flushCache; //!< Tells SQLite to flush its in-memory cache to disk.
+ (int64_t)setMemoryLimit:(int64_t)memoryLimit; //!< Sets a soft heap memory limit for SQLite

- (void)queueBlock:(dispatch_block_t)block; //!< Queues a block for execution on the SQLite thread

@end

extern NSErrorDomain OCSQLiteErrorDomain; //!< Native SQLite errors

extern NSErrorDomain OCSQLiteDBErrorDomain; //!< OCSQLiteDB errors

extern OCSQLiteJournalMode OCSQLiteJournalModeDelete; 	//!< Delete Journal Mode (SQLite default)
extern OCSQLiteJournalMode OCSQLiteJournalModeWAL; 	//!< Write-Ahead-Log Journal Mode

NS_ASSUME_NONNULL_END

#define OCSQLiteError(errorCode) [NSError errorWithDomain:OCSQLiteErrorDomain code:errorCode userInfo:@{ NSDebugDescriptionErrorKey : [NSString stringWithFormat:@"%s [%@:%d]", __PRETTY_FUNCTION__, [[NSString stringWithUTF8String:__FILE__] lastPathComponent], __LINE__] }] //!< Macro that creates an NSError from an SQLite error code, but also adds method name, source file and line number)

#define OCSQLiteDBError(errorCode) [NSError errorWithDomain:OCSQLiteDBErrorDomain code:errorCode userInfo:@{ NSDebugDescriptionErrorKey : [NSString stringWithFormat:@"%s [%@:%d]", __PRETTY_FUNCTION__, [[NSString stringWithUTF8String:__FILE__] lastPathComponent], __LINE__] }] //!< Macro that creates an NSError from an OCSQLiteDBError error code, but also adds method name, source file and line number)

#define OCSQLiteLastDBError(db) [NSError errorWithDomain:OCSQLiteErrorDomain code:sqlite3_errcode(db) userInfo:@{ NSDebugDescriptionErrorKey : [NSString stringWithFormat:@"%s [%@:%d]: %s", __PRETTY_FUNCTION__, [[NSString stringWithUTF8String:__FILE__] lastPathComponent], __LINE__, sqlite3_errmsg(db)] }]

#import "OCSQLiteQuery.h"
