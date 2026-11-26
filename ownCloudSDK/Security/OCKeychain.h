//
//  OCKeychain.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 16.02.18.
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

NS_ASSUME_NONNULL_BEGIN

@interface OCKeychain : NSObject <OCLogTagging>
{
	NSString *_accessGroupIdentifier;
}

- (instancetype)initWithAccessGroupIdentifier:(NSString *)accessGroupIdentifier;

#pragma mark - Data interface
- (nullable NSData *)readDataFromKeychainItemForAccount:(NSString *)account path:(NSString *)path;
- (nullable NSError *)writeData:(nullable NSData *)data toKeychainItemForAccount:(NSString *)account path:(NSString *)path;
- (nullable NSError *)removeKeychainItemForAccount:(NSString *)account path:(NSString *)path;
- (nullable NSError *)wipe;

#pragma mark - Object interface
- (nullable id)readObjectFromKeychainItemForAccount:(NSString *)account path:(NSString *)path allowedClasses:(NSSet<Class> *)allowedClasses rootClass:(Class)rootClass error:(NSError * _Nullable * _Nullable)outError;
- (nullable NSError *)writeObject:(nullable id)object toKeychainItemForAccount:(NSString *)account path:(NSString *)path;

@end

NS_ASSUME_NONNULL_END
