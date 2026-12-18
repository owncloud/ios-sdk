//
//  OCSQLiteResultSet.h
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

@class OCSQLiteStatement;
@class OCSQLiteResultSet;

typedef NSDictionary<NSString*,id<NSObject>>* OCSQLiteRowDictionary;

NS_ASSUME_NONNULL_BEGIN

typedef id _Nullable (^OCSQLiteResultSetColumnFilter)(id object);
typedef void(^OCSQLiteResultSetIterator)(OCSQLiteResultSet *resultSet, NSUInteger line, OCSQLiteRowDictionary rowDictionary, BOOL *stop);

@interface OCSQLiteResultSet : NSObject
{
	OCSQLiteStatement *_statement;
	sqlite3_stmt *_sqlStatement;

	NSArray<NSString *> *_columnNames;
	NSMutableDictionary<NSNumber *, OCSQLiteResultSetColumnFilter> *filtersByColumnIndex;

	BOOL _endOfResultSetReached;
}

@property(strong) OCSQLiteStatement *statement;

- (instancetype)initWithStatement:(OCSQLiteStatement *)statement;

- (NSUInteger)iterateUsing:(OCSQLiteResultSetIterator)iterator error:( NSError * _Nullable *)outError; //!< Iterate over the result set using an interator block

- (nullable OCSQLiteRowDictionary)nextRowDictionaryWithError:(NSError * _Nullable *)outError; //!< Retrieve the next row in the result set as a dictionary.

@end

NS_ASSUME_NONNULL_END
