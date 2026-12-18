//
//  OCAuthenticationMethodBasicAuth.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.02.18.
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

#import "OCAuthenticationMethod.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCAuthenticationMethodBasicAuth : OCAuthenticationMethod

+ (nullable NSData *)authenticationDataForUsername:(NSString *)userName passphrase:(NSString *)passPhrase authenticationHeaderValue:(NSString * _Nullable * _Nullable)outAuthenticationHeaderValue error:(NSError * _Nullable * _Nullable)outError; //!< Generates authentication data for basic auth without reaching out to the server. Useful for building tests. Should not be used for anything other than implementing tests.

@end

extern OCAuthenticationMethodIdentifier OCAuthenticationMethodIdentifierBasicAuth;

NS_ASSUME_NONNULL_END
