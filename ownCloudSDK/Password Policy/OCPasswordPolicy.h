//
//  OCPasswordPolicy.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 06.02.24.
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

@class OCPasswordPolicyRule;
@class OCPasswordPolicyReport;

NS_ASSUME_NONNULL_BEGIN

@interface OCPasswordPolicy : NSObject

@property(strong,nullable) NSArray<OCPasswordPolicyRule *> *rules; //!< The rules checked by this password policy

- (instancetype)initWithRules:(NSArray<OCPasswordPolicyRule *> *)rules; //!< Initialize a new password policy with the provided array of rules
- (OCPasswordPolicyReport *)validate:(NSString *)password; //!< Validates the passed password and returns a report

@end

NS_ASSUME_NONNULL_END
