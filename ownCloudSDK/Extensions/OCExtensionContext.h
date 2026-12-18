//
//  OCExtensionContext.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.08.18.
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
#import "OCExtensionLocation.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCExtensionContext : NSObject

@property(nullable,strong) OCExtensionLocation *location; //!< The type and location of the extension(s) that suit this context.

@property(nullable,strong) OCExtensionRequirements requirements; //!< If specified: requirements that extension(s) must meet to suit the context.

@property(nullable,strong) OCExtensionRequirements preferences; //!< If specified: "soft" version of .requirements. If met, increases the priority of the match. Extensions not meeting preferences will still be included, just rank lower.

@property(nullable,strong) NSError *error; //!< Any error occuring in an extension while trying to provide the object

+ (instancetype)contextWithLocation:(nullable OCExtensionLocation *)location requirements:(nullable OCExtensionRequirements)requirements preferences:(nullable OCExtensionRequirements)preferences;

@end

NS_ASSUME_NONNULL_END
