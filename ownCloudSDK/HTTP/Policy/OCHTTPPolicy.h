//
//  OCHTTPPolicy.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 20.07.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

/*
// OCHTTPPolicy should allow these things
// - access request before scheduling (to add credentials)
// - access request after certificate is known (to validate, apply custom policies)
// - handle response and provide an instruction (to re-queue requests with failed validation or network errors)
// - be fully serializable (for persistance in pipeline backend)

- (NSArray<OCHTTPPolicy *> *)policiesForPipeline:(OCHTTPPipeline *)pipeline; //!< Array of policies that need to be fulfilled to let a request be sent. Called automatically at every attach. Call -[OCPipeline policiesChangedForPartition:] while attached to ask OCHTTPPipeline to call this.

- (void)pipeline:(OCHTTPPipeline *)pipeline handlePolicy:(OCHTTPPolicy *)policy error:(NSError *)error; //!< Called whenever there is an error validating a security policy. Provides enough info to create an issue and the proceed handler allows reacting to it (f.ex. via error userinfo provide OCCertificate *certificate, BOOL userAcceptanceRequired, OCConnectionCertificateProceedHandler proceedHandler).
*/

#import <Foundation/Foundation.h>
#import "OCHTTPPipeline.h"
#import "OCHTTPRequest.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSString* OCHTTPPolicyIdentifier NS_TYPED_ENUM;

@interface OCHTTPPolicy : NSObject <OCLogTagging, NSSecureCoding>

@property(strong,readonly) OCHTTPPolicyIdentifier identifier;

- (instancetype)initWithIdentifier:(OCHTTPPolicyIdentifier)identifier;

- (void)validateCertificate:(nonnull OCCertificate *)certificate forRequest:(nonnull OCHTTPRequest *)request validationResult:(OCCertificateValidationResult)validationResult validationError:(nonnull NSError *)validationError proceedHandler:(nonnull OCConnectionCertificateProceedHandler)proceedHandler;

@end

extern OCHTTPPolicyIdentifier OCHTTPPolicyIdentifierConnection;

NS_ASSUME_NONNULL_END
