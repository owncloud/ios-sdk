//
//  OCConnection+OCMocking.h
//  ownCloudMocking
//
//  Created by Javier Gonzalez on 19/10/2018.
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

#import <ownCloudSDK/ownCloudSDK.h>
#import "OCMockManager.h"

@interface OCConnection (OCMocking)

- (void)ocm_prepareForSetupWithOptions:(NSDictionary<NSString *, id> *)options completionHandler:(void(^)(OCIssue *issue, NSURL *suggestedURL, NSArray <OCAuthenticationMethodIdentifier> *supportedMethods, NSArray <OCAuthenticationMethodIdentifier> *preferredAuthenticationMethods))completionHandler;

- (void)ocm_generateAuthenticationDataWithMethod:(OCAuthenticationMethodIdentifier)methodIdentifier options:(OCAuthenticationMethodBookmarkAuthenticationDataGenerationOptions)options completionHandler:(void(^)(NSError *error, OCAuthenticationMethodIdentifier authenticationMethodIdentifier, NSData *authenticationData))completionHandler;

@end

// Block and mock location for every mockable method
typedef void(^OCMockOCConnectionPrepareForSetupWithOptionsBlock)(OCConnection *connection, NSDictionary<NSString *, id> *options, void(^completionHandler)(OCIssue *issue, NSURL *suggestedURL, NSArray <OCAuthenticationMethodIdentifier> *supportedMethods, NSArray <OCAuthenticationMethodIdentifier> *preferredAuthenticationMethods));
extern OCMockLocation OCMockLocationOCConnectionPrepareForSetupWithOptions;

typedef void(^OCMockOCConnectionGenerateAuthenticationDataWithMethodBlock)(OCConnection *connection, OCAuthenticationMethodIdentifier methodIdentifier, OCAuthenticationMethodBookmarkAuthenticationDataGenerationOptions options, void(^completionHandler)(NSError *error, OCAuthenticationMethodIdentifier authenticationMethodIdentifier, NSData *authenticationData));
extern OCMockLocation OCMockLocationOCConnectionGenerateAuthenticationDataWithMethod;

typedef NSProgress *(^OCMockOCConnectionConnectWithCompletionHandlerBlock)(OCConnection *connection, void (^completionHandler)(NSError *, OCIssue *));
extern OCMockLocation OCMockLocationOCConnectionConnectWithCompletionHandler;

typedef void(^OCMockOCConnectionDisconnectWithCompletionHandlerBlock)(OCConnection *connection, dispatch_block_t completionHandler, BOOL invalidate);
extern OCMockLocation OCMockLocationOCConnectionDisconnectWithCompletionHandlerInvalidate;
