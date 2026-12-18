//
//  OCKeyValueRecord.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 23.08.19.
//  Copyright © 2019 ownCloud GmbH. All rights reserved.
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

NS_ASSUME_NONNULL_BEGIN

typedef NSUInteger OCKeyValueRecordSeed;

typedef NS_ENUM(NSUInteger, OCKeyValueRecordType)
{
	OCKeyValueRecordTypeValue,
	OCKeyValueRecordTypeStack
};

@interface OCKeyValueRecord : NSObject <NSSecureCoding>

@property(assign, readonly) OCKeyValueRecordSeed seed; //!< Seed value of the record. Changes whenever the record is updated.
@property(assign, readonly) OCKeyValueRecordType type; //!< The type of record.

@property(strong, nullable, readonly) NSData *data; //!< Data from serializing .object
@property(strong, nullable, readonly) id<NSSecureCoding> object; //!< Object from deserializing .data

- (instancetype)initWithValue:(id<NSSecureCoding>)value; //!< Creates a record of type value with the given object
- (instancetype)initWithKeyValueStack; //!< Creates a record of type stack with a new OCKeyValueStack as object

- (void)updateWithObject:(id<NSSecureCoding>)object; //!< Updates .object and .data with the provided object
- (BOOL)updateFromRecord:(OCKeyValueRecord *)otherRecord; //!< Checks otherRecord for updates and applies them. Returns YES if the record was updated from otherRecord's data, NO otherwise.

- (nullable id<NSSecureCoding>)decodeObjectWithClasses:(NSSet<Class> *)decodeClasses; //!< Decodes .data using .decodeClasses and caches the decoded object.

@end

NS_ASSUME_NONNULL_END
