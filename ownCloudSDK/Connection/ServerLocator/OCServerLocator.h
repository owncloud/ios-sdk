//
//  OCServerLocator.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 08.11.21.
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

#import <Foundation/Foundation.h>
#import "OCExtension.h"
#import "OCConnection.h"
#import "OCHTTPRequest.h"

typedef NSString* OCServerLocatorIdentifier NS_TYPED_EXTENSIBLE_ENUM;
typedef NSError *_Nullable (^OCServerLocatorRequestSender)(OCHTTPRequest *_Nonnull request);

NS_ASSUME_NONNULL_BEGIN

@interface OCServerLocator : NSObject <OCClassSettingsSupport>

#pragma mark - Locator retrieval
@property(class,nonatomic,readonly,strong,nullable) OCServerLocatorIdentifier useServerLocatorIdentifier;
+ (nullable OCServerLocator *)serverLocatorForIdentifier:(nullable OCServerLocatorIdentifier)useLocatorIdentifier;

#pragma mark - Properties
@property(strong,nullable) NSURL *url;
@property(strong,nullable) NSString *userName;

@property(strong,nullable) NSDictionary<OCConnectionSetupOptionKey, id> *options;

@property(copy) OCServerLocatorRequestSender requestSender;

- (NSError * _Nullable)locate;

@end

extern OCExtensionType OCExtensionTypeServerLocator;
extern OCClassSettingsIdentifier OCClassSettingsIdentifierServerLocator;
extern OCClassSettingsKey OCClassSettingsKeyServerLocatorUse;

NS_ASSUME_NONNULL_END
