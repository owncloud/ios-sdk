//
//  OCLogWriter.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 31.10.18.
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
#import "OCLogger.h"
#import "OCLogComponent.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_OPTIONS(NSUInteger, OCLogLineFlag)
{
	OCLogLineFlagLineFirst = (1 << 0),
	OCLogLineFlagLineInbetween = (1 << 1),
	OCLogLineFlagLineLast = (1 << 2),

	OCLogLineFlagTotalLineCountGreaterTwo = (1 << 3),
	OCLogLineFlagSingleLinesModeEnabled = (1 << 4)
};

typedef void(^OCLogWriteHandler)(NSData *messageData);

@interface OCLogWriter : OCLogComponent
{
	BOOL _isOpen;

	OCLogWriteHandler _writeHandler;
	
	NSTimeInterval _rotationInterval;
}

@property(strong,readonly,nonatomic) NSString *name;

@property(readonly) BOOL isOpen;

@property(copy) OCLogWriteHandler writeHandler;

@property (readwrite, assign) NSTimeInterval rotationInterval;

- (instancetype)initWithWriteHandler:(OCLogWriteHandler)writeHandler;

- (nullable NSError *)open;	//!< Opens the log for writing
- (nullable NSError *)close;	//!< Closes the log

- (void)appendMessageWithLogLevel:(OCLogLevel)logLevel date:(NSDate *)date threadID:(uint64_t)threadID isMainThread:(BOOL)isMainThread privacyMasked:(BOOL)privacyMasked functionName:(NSString *)functionName file:(NSString *)file line:(NSUInteger)line tags:(nullable NSArray<OCLogTagName> *)tags flags:(OCLogLineFlag)flags message:(NSString *)message; //!< By default composes the parameters and calls -appendMessage:
- (void)appendMessageData:(NSData *)data; //!< Called by the default implementation of -appendMessageWithLogLevel:functionName:file:line:message:

+ (NSString*)timestampStringFrom:(NSDate*)date;

@end

extern OCLogComponentIdentifier OCLogComponentIdentifierWriterStandardError;

NS_ASSUME_NONNULL_END
