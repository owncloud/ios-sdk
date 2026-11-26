//
//  OCAuthenticationBrowserSession.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 02.12.19.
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

#import "OCAuthenticationBrowserSession.h"

@implementation OCAuthenticationBrowserSession

- (instancetype)initWithURL:(NSURL *)authorizationRequestURL callbackURLScheme:(NSString *)scheme options:(nullable OCAuthenticationMethodBookmarkAuthenticationDataGenerationOptions)options completionHandler:(OCAuthenticationBrowserSessionCompletionHandler)completionHandler
{
	if ((self = [super init]) != nil)
	{
		_url = authorizationRequestURL;
		_scheme = scheme;
		_options = options;
		_completionHandler = [completionHandler copy];
	}

	return (self);
}

- (UIViewController *)hostViewController
{
	return (_options[OCAuthenticationMethodPresentingViewControllerKey]);
}

- (BOOL)start
{
	return (NO);
}

- (void)completedWithCallbackURL:(nullable NSURL *)callbackURL error:(nullable NSError *)error
{
	if (_completionHandler != nil)
	{
		_completionHandler(callbackURL, error);
		_completionHandler = nil;
	}
}

#pragma mark - Class settings
+ (OCClassSettingsIdentifier)classSettingsIdentifier
{
	return (OCClassSettingsIdentifierBrowserSession);
}

+ (nullable NSDictionary<OCClassSettingsKey, id> *)defaultSettingsForIdentifier:(OCClassSettingsIdentifier)identifier
{
	return (@{});
}

@end

OCClassSettingsIdentifier OCClassSettingsIdentifierBrowserSession = @"browser-session";
