//
//  OCAuthenticationMethodOpenIDConnect.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 22.05.19.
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

#import "OCAuthenticationMethodOAuth2.h"
#import "OCClassSettings.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCAuthenticationMethodOpenIDConnect : OCAuthenticationMethodOAuth2
{
	NSDictionary<NSString *, id> *_openIDConfig;
}

@end

extern OCAuthenticationMethodIdentifier OCAuthenticationMethodIdentifierOpenIDConnect;

extern OCClassSettingsKey OCAuthenticationMethodOpenIDConnectRedirectURI;
extern OCClassSettingsKey OCAuthenticationMethodOpenIDConnectScope;
extern OCClassSettingsKey OCAuthenticationMethodOpenIDConnectPrompt;
extern OCClassSettingsKey OCAuthenticationMethodOpenIDRegisterClient;
extern OCClassSettingsKey OCAuthenticationMethodOpenIDRegisterClientNameTemplate;
extern OCClassSettingsKey OCAuthenticationMethodOpenIDFallbackOnClientRegistrationFailure;

NS_ASSUME_NONNULL_END
