//
//  OCProgressManager.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 19.02.19.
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
#import "OCProgress.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCProgressManager : NSObject <OCProgressResolver>

@property(class,readonly,nonatomic,strong) OCProgressManager *sharedProgressManager;

#pragma mark - Registered progress objects
- (nullable OCProgress *)registeredProgressWithIdentifier:(OCProgressID)progressID;

- (void)registerProgress:(OCProgress *)progress;
- (void)unregisterProgress:(OCProgress *)progress;

@end

extern OCProgressPathElementIdentifier OCProgressPathElementIdentifierManagerRoot;

NS_ASSUME_NONNULL_END
