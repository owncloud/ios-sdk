//
//  OCSQLiteTransaction.m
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

#import "OCSQLiteTransaction.h"

@implementation OCSQLiteTransaction

+ (instancetype)transactionWithQueries:(NSArray <OCSQLiteQuery *> *)queries type:(OCSQLiteTransactionType)type completionHandler:(OCSQLiteTransactionCompletionHandler)completionHandler
{
	OCSQLiteTransaction *transaction = [OCSQLiteTransaction new];

	transaction.type = type;
	transaction.queries = queries;
	transaction.completionHandler = completionHandler;

	return (transaction);
}

+ (instancetype)transactionWithBlock:(OCSQLiteTransactionBlock)block type:(OCSQLiteTransactionType)type completionHandler:(OCSQLiteTransactionCompletionHandler)completionHandler
{
	OCSQLiteTransaction *transaction = [OCSQLiteTransaction new];

	transaction.type = type;
	transaction.transactionBlock = block;
	transaction.completionHandler = completionHandler;

	return (transaction);
}

#pragma mark - Init & Dealloc
- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_commit = YES;
	}

	return(self);
}

@end

NSErrorUserInfoKey OCSQLiteTransactionFailedRequestKey = @"OCSQLiteTransactionFailedRequestKey";
