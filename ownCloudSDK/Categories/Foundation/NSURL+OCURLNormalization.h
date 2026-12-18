//
//  NSURL+OCURLNormalization.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 02.03.18.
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

@interface NSURL (OCURLNormalization)

+ (nullable NSURL *)URLWithUsername:(NSString * _Nullable * _Nullable )outUserName password:(NSString * _Nullable * _Nullable )outPassword afterNormalizingURLString:(NSString *)urlString protocolWasPrepended:(BOOL * _Nullable)outProtocolWasPrepended;

@property(strong,nullable,readonly,nonatomic) NSNumber *effectivePort;

- (BOOL)hasSameSchemeHostAndPortAs:(NSURL *)otherURL;

@property(strong,nullable,readonly,nonatomic) NSString *standardizedFileURLPath;
- (BOOL)isIdenticalOrChildOf:(NSURL *)parentFileURL;
- (BOOL)isLocatedWithin:(NSURL *)parentFileURL standardizeParent:(BOOL)standardizeParent; //!< Returns YES if the receiver is a file URL located within parentURL

@end

NS_ASSUME_NONNULL_END
