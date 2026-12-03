//
//  OCPasswordPolicyRuleCharacters.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.02.24.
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

#import <ownCloudSDK/ownCloudSDK.h>

NS_ASSUME_NONNULL_BEGIN

@interface OCPasswordPolicyRuleCharacters : OCPasswordPolicyRule

@property(strong,nullable) NSString *localizedName; //!< A localized description of the matching characters. F.ex. "upper-case characters"

@property(strong,nullable) NSString *validCharacters; //!< A string with valid characters.
@property(strong,nullable) NSCharacterSet *validCharactersSet; //!< A character set with all valid characters. This can be wider than .validCharacters.

@property(strong,nullable) NSNumber *minimumCount; //!< The minimum number of matching characters required by this rule.
@property(strong,nullable) NSNumber *maximumCount; //!< The maximum number of matching characters allowed by this rule.

- (instancetype)initWithCharacters:(nullable NSString *)characters characterSet:(nullable NSCharacterSet *)characterSet minimumCount:(nullable NSNumber *)minimumCount maximumCount:(nullable NSNumber *)maximumCount localizedDescription:(nullable NSString *)localizedDescription localizedName:(NSString *)localizedName;

- (NSUInteger)charactersMatchCountIn:(NSString *)password; //!< Returns the number of characters matching the rule

@end

NS_ASSUME_NONNULL_END
