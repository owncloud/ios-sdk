//
//  OCRateLimiter.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 07.03.19.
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

@interface OCRateLimiter : NSObject

@property(assign) NSTimeInterval minimumTime; //!< The minimum amount of time that should pass before invoking the action again

- (instancetype)initWithMinimumTime:(NSTimeInterval)minimumTime;

- (void)runRateLimitedBlock:(dispatch_block_t)block;

@end

NS_ASSUME_NONNULL_END
