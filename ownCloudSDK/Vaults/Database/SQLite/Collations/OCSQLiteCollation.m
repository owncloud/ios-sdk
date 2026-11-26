//
//  OCSQLiteCollation.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 22.11.21.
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

#import "OCSQLiteCollation.h"
#import "OCSQLiteDB.h"

static int collationCompareUTF8(void *pArg, int str1Len, const void *str1Bytes, int str2Len, const void *str2Bytes)
{
	OCSQLiteCollation *collation = (__bridge OCSQLiteCollation *)pArg;
	NSString *str1 = [[NSString alloc] initWithBytes:str1Bytes length:str1Len encoding:NSUTF8StringEncoding];
	NSString *str2 = [[NSString alloc] initWithBytes:str2Bytes length:str2Len encoding:NSUTF8StringEncoding];

	return ((int)[collation compare:str1 with:str2]);
}

static int collationCompareUTF16(void *pArg, int str1Len, const void *str1Bytes, int str2Len, const void *str2Bytes)
{
	OCSQLiteCollation *collation = (__bridge OCSQLiteCollation *)pArg;
	NSString *str1 = [[NSString alloc] initWithBytes:str1Bytes length:str1Len encoding:NSUTF16StringEncoding];
	NSString *str2 = [[NSString alloc] initWithBytes:str2Bytes length:str2Len encoding:NSUTF16StringEncoding];

	return ((int)[collation compare:str1 with:str2]);
}

static int collationCompareUTF16BE(void *pArg, int str1Len, const void *str1Bytes, int str2Len, const void *str2Bytes)
{
	OCSQLiteCollation *collation = (__bridge OCSQLiteCollation *)pArg;
	NSString *str1 = [[NSString alloc] initWithBytes:str1Bytes length:str1Len encoding:NSUTF16BigEndianStringEncoding];
	NSString *str2 = [[NSString alloc] initWithBytes:str2Bytes length:str2Len encoding:NSUTF16BigEndianStringEncoding];

	return ((int)[collation compare:str1 with:str2]);
}

static int collationCompareUTF16LE(void *pArg, int str1Len, const void *str1Bytes, int str2Len, const void *str2Bytes)
{
	OCSQLiteCollation *collation = (__bridge OCSQLiteCollation *)pArg;
	NSString *str1 = [[NSString alloc] initWithBytes:str1Bytes length:str1Len encoding:NSUTF16LittleEndianStringEncoding];
	NSString *str2 = [[NSString alloc] initWithBytes:str2Bytes length:str2Len encoding:NSUTF16LittleEndianStringEncoding];

	return ((int)[collation compare:str1 with:str2]);
}

@implementation OCSQLiteCollation

+ (NSComparator)sortComparator
{
	return (nil);
}

- (void)registerCollationFor:(OCSQLiteDB *)sqlDB representationHint:(OCSQLiteTextRepresentation)eTextRep
{
	sqlite3 *db;

	if ((db = sqlDB.sqlite3DB) != NULL)
	{
		sqlite3_create_collation_v2(db, self.name.UTF8String, OCSQLiteTextRepresentationUTF8,    (__bridge void *)self, collationCompareUTF8,    NULL);
		sqlite3_create_collation_v2(db, self.name.UTF8String, OCSQLiteTextRepresentationUTF16,   (__bridge void *)self, collationCompareUTF16,   NULL);
		sqlite3_create_collation_v2(db, self.name.UTF8String, OCSQLiteTextRepresentationUTF16LE, (__bridge void *)self, collationCompareUTF16LE, NULL);
		sqlite3_create_collation_v2(db, self.name.UTF8String, OCSQLiteTextRepresentationUTF16BE, (__bridge void *)self, collationCompareUTF16BE, NULL);
	}
}

- (NSComparisonResult)compare:(NSString *)string1 with:(NSString *)string2
{
	NSComparator comparator =  [self.class sortComparator];

	if (comparator != nil)
	{
		return (comparator(string1, string2));
	}

	return (NSOrderedSame);
}

@end
