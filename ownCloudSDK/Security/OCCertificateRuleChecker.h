//
//  OCCertificateRuleChecker.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 12.04.19.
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
#import "OCCertificate.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCCertificateRuleChecker : NSObject

@property(strong) OCCertificate *certificate;
@property(nullable,strong) OCCertificate *otherCertificate;

@property(strong) NSString *rule;

#pragma mark - Creation
+ (instancetype)ruleWithCertificate:(OCCertificate *)certificate newCertificate:(nullable OCCertificate *)newCertificate rule:(NSString *)rule;

#pragma mark - Evaluation
- (void)evaluateRuleWithCompletionHandler:(void(^)(BOOL passedCheck))completionHandler; //!< Evaluates the provided rule and calls the completion handler when done.
- (BOOL)evaluateRule; //!< Helper method to evaluate the provided rule synchronously. Use the async version instead whenever possible.

#pragma mark - Computed values
- (BOOL)certificatesHaveIdenticalParents; //!< YES if the parents of both certificate and newCertificate are identical.
- (BOOL)parentCertificatesHaveIdenticalPublicKeys; //!< YES if the parents of both certificate and newCertificate have identical public keys.

@end

@interface OCCertificate (RuleChecker)

// These should only be used in the context of OCCertificateRuleChecker rules
- (NSString *)validationResult; //!< A string representation of the OCCertificateValidationResult: "error", "rejected", "promptUser", "passed", "userAccepted". Use only in context of OCCertificateRuleChecker rules.
- (BOOL)passedValidationOrIsUserAccepted; //!< Returns YES if validation finished with "passed" or "userAccepted".
- (NSData *)publicKeyData; //!< The bytes of the public key. Use only in context of OCCertificateRuleChecker rules.

@end

NS_ASSUME_NONNULL_END
