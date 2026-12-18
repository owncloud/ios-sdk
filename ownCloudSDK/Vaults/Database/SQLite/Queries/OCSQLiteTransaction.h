//
//  OCSQLiteTransaction.h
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
#import "OCSQLiteQuery.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSError * _Nullable(^OCSQLiteTransactionBlock)(OCSQLiteDB *db, OCSQLiteTransaction *transaction);
typedef void(^OCSQLiteTransactionCompletionHandler)(OCSQLiteDB *db, OCSQLiteTransaction *transaction, NSError * _Nullable error);

typedef NS_ENUM(NSUInteger, OCSQLiteTransactionType) //!< See https://www.sqlite.org/lang_transaction.html
{
	OCSQLiteTransactionTypeDeferred,  //!< SQLite default. Locks on the database are not acquired until the first read or write. Another thread or process could create its own transaction between start of the commit and the first access.
	OCSQLiteTransactionTypeImmediate, //!< Locks database immediately. No other thread/process can write to the database, but continue to read.
	OCSQLiteTransactionTypeExclusive  //!< Locks database exclusively: no other thread/process can read from or write to the database until transaction is finished (except for read_uncommitted connections).
};

@interface OCSQLiteTransaction : NSObject

@property(assign) OCSQLiteTransactionType type;

@property(nullable,strong) NSArray <OCSQLiteQuery *> *queries; //!< An array of queries to execute in this transaction
@property(nullable,copy) OCSQLiteTransactionBlock transactionBlock; //!< A custom block to execute in this transaction

@property(assign) BOOL commit; //!< After running .queries or transactionBlock, this value is checked to see if the transaction should be committed (YES) or rolled back (NO). Defaults to YES.

@property(nullable,copy) OCSQLiteTransactionCompletionHandler completionHandler; //!< Called after commit or rollback of transaction.

@property(nullable,strong) id userInfo; //!< User info. Can be used to store any kind of object.

+ (instancetype)transactionWithQueries:(NSArray <OCSQLiteQuery *> *)queries type:(OCSQLiteTransactionType)type completionHandler:(nullable OCSQLiteTransactionCompletionHandler)completionHandler;
+ (instancetype)transactionWithBlock:(OCSQLiteTransactionBlock)block type:(OCSQLiteTransactionType)type completionHandler:(nullable OCSQLiteTransactionCompletionHandler)completionHandler;

@end

extern NSErrorUserInfoKey OCSQLiteTransactionFailedRequestKey;

#define INSTALL_TRANSACTION_ERROR_COLLECTION_RESULT_HANDLER \
	__block NSError *transactionError = nil;  \
	OCSQLiteDBResultHandler resultHandler = ^(OCSQLiteDB *db, NSError *error, OCSQLiteTransaction *transaction, OCSQLiteResultSet *resultSet) {  \
		if (error != nil)  \
		{  \
			transactionError = error;  \
		}  \
	};

NS_ASSUME_NONNULL_END
