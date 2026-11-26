//
//  OCProcessSession.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 20.12.18.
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

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, OCProcessType)
{
	OCProcessTypeApp,
	OCProcessTypeExtension
};

@interface OCProcessSession : NSObject <NSSecureCoding>

@property(strong) NSUUID *uuid; //!< Process session UUID. This is used to distinguish between two runs of the same app.
@property(strong) NSString *bundleIdentifier; //!< Bundle identifier of the main bundle of this session. This is used to distinguish between processes.
@property(strong) NSDate *lastActive; //!< Time at which the session's process was launched and/or last updated its session data (f.ex. following a ping)
@property(strong) NSNumber *bootTimestamp; //!< Time of boot of the system this session was created on
@property(assign) OCProcessType processType; //!< Type of process (extension, app, ..)

- (instancetype)initForProcess;

#pragma mark - Serialization tools
+ (instancetype)processSessionFromSerializedData:(NSData *)serializedData;
- (nullable NSData *)serializedData;

@end

NS_ASSUME_NONNULL_END
