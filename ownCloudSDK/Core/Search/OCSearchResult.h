//
//  OCSearchResult.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 31.10.24.
//  Copyright © 2024 ownCloud GmbH. All rights reserved.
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
#import "OCDataSource.h"
#import "OCTypes.h"
#import "OCProgress.h"
#import "OCEvent.h"
#import "OCCore.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCSearchResult : NSObject

@property(weak,nullable) OCCore *core;

@property(strong) OCKQLQuery kqlQuery;
@property(strong) OCDataSource *results;

@property(strong,nullable) NSError *error;

@property(strong,nullable) OCProgress *progress;
- (void)cancel;

- (instancetype)initWithKQLQuery:(OCKQLQuery)kqlQuery core:(OCCore *)core;

// MARK: - Internals
- (void)_handleResultEvent:(OCEvent *)event;

@end

NS_ASSUME_NONNULL_END
