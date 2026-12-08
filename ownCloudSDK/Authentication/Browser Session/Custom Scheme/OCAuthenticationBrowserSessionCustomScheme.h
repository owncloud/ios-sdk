//
//  OCAuthenticationBrowserSessionCustomScheme.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 05.05.21.
//  Copyright © 2021 ownCloud GmbH. All rights reserved.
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

NS_ASSUME_NONNULL_BEGIN

@class OCAuthenticationBrowserSessionCustomScheme;

typedef dispatch_block_t _Nullable (^OCAuthenticationBrowserSessionCustomSchemeBusyPresenter)(OCAuthenticationBrowserSessionCustomScheme *browserSession, dispatch_block_t userCancelledAction); //!< Show a busy status to the user, with the ability to cancel. When cancelled, userCancelledAction should be called. Returns a block to dismiss the busy status. That block is always called when the browser session completes, but also when userCancelledAction is called.

@interface OCAuthenticationBrowserSessionCustomScheme : OCAuthenticationBrowserSession

@property(class,nonatomic,strong,nullable) OCAuthenticationBrowserSessionCustomScheme *activeSession;
@property(class,nonatomic,copy,nullable) OCAuthenticationBrowserSessionCustomSchemeBusyPresenter busyPresenter;

+ (BOOL)handleOpenURL:(NSURL *)url;
+ (BOOL)openURL:(NSURL*)url options:(NSDictionary<UIApplicationOpenExternalURLOptionsKey, id> *)options completionHandler:(void (^ __nullable)(BOOL success))completion;

@property(readonly,strong,nonatomic,nullable) NSString *plainCustomScheme;
@property(readonly,strong,nonatomic,nullable) NSString *secureCustomScheme;

@end

extern OCClassSettingsKey OCClassSettingsKeyItemBrowserSessionCustomSchemePlain;
extern OCClassSettingsKey OCClassSettingsKeyItemBrowserSessionCustomSchemeSecure;

NS_ASSUME_NONNULL_END
