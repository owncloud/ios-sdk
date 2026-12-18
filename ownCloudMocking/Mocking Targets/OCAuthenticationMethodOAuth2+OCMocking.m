//
//  OCAuthenticationMethodOAuth2+OCMocking.m
//  ownCloudMocking
//
//  Created by Felix Schwarz on 17.12.18.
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

#import "OCAuthenticationMethodOAuth2+OCMocking.h"

@implementation OCAuthenticationMethodOAuth2 (OCMocking)

+ (void)load
{
	[self addMockLocation:OCMockLocationAuthenticationMethodOAuth2StartAuthenticationSessionForURLSchemeCompletionHandler
	      forClassSelector:@selector(startAuthenticationSession:forURL:scheme:options:completionHandler:)
	      with:@selector(ocm_oa2_startAuthenticationSession:forURL:scheme:options:completionHandler:)];
}

+ (BOOL)ocm_oa2_startAuthenticationSession:(__autoreleasing id *)authenticationSession forURL:(NSURL *)authorizationRequestURL scheme:(NSString *)scheme options:(nullable OCAuthenticationMethodBookmarkAuthenticationDataGenerationOptions)options completionHandler:(void(^)(NSURL *_Nullable callbackURL, NSError *_Nullable error))oauth2CompletionHandler
{
	OCMockAuthenticationMethodOAuth2StartAuthenticationSessionForURLSchemeCompletionHandlerBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationAuthenticationMethodOAuth2StartAuthenticationSessionForURLSchemeCompletionHandler]) != nil)
	{
		return (mockBlock(authenticationSession, authorizationRequestURL, scheme, options, oauth2CompletionHandler));
	}
	else
	{
		return ([self ocm_oa2_startAuthenticationSession:authenticationSession forURL:authorizationRequestURL scheme:scheme options:options completionHandler:oauth2CompletionHandler]);
	}
}

@end

OCMockLocation OCMockLocationAuthenticationMethodOAuth2StartAuthenticationSessionForURLSchemeCompletionHandler = @"OCAuthenticationMethodOAUth2.startAuthenticationSessionForURLSchemeCompletionHandler";
