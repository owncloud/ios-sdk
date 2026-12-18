//
//  OCAuthenticationBrowserSession.h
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

#import <UIKit/UIKit.h>
#import "OCAuthenticationMethod.h"
#import "OCClassSettings.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^OCAuthenticationBrowserSessionCompletionHandler)(NSURL *_Nullable callbackURL, NSError *_Nullable error);

@interface OCAuthenticationBrowserSession : NSObject <OCClassSettingsSupport>

@property(strong,readonly) NSURL *url;
@property(strong,readonly) NSString *scheme;
@property(nullable,strong,readonly) OCAuthenticationMethodBookmarkAuthenticationDataGenerationOptions options;
@property(nullable,strong,readonly,nonatomic) UIViewController *hostViewController; //!< Convenience accessor for options[OCAuthenticationMethodPresentingViewControllerKey]
@property(copy) OCAuthenticationBrowserSessionCompletionHandler completionHandler;

- (instancetype)initWithURL:(NSURL *)authorizationRequestURL callbackURLScheme:(NSString *)scheme options:(nullable OCAuthenticationMethodBookmarkAuthenticationDataGenerationOptions)options completionHandler:(OCAuthenticationBrowserSessionCompletionHandler)completionHandler;

- (BOOL)start;

- (void)completedWithCallbackURL:(nullable NSURL *)callbackURL error:(nullable NSError *)error;

@end

extern OCClassSettingsIdentifier OCClassSettingsIdentifierBrowserSession;

NS_ASSUME_NONNULL_END
