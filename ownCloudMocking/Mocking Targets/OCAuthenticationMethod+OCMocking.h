//
//  OCAuthenticationMethod+OCMocking.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 11.07.18.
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

@interface OCAuthenticationMethod (OCMocking)

// Counterparts of mockable methods
+ (void)ocm_detectAuthenticationMethodSupportForConnection:(OCConnection *)connection withServerResponses:(NSDictionary<NSURL *, OCHTTPRequest *> *)serverResponses options:(OCAuthenticationMethodDetectionOptions)options completionHandler:(void(^)(OCAuthenticationMethodIdentifier identifier, BOOL supported))completionHandler;

- (void)ocm_generateBookmarkAuthenticationDataWithConnection:(OCConnection *)connection options:(OCAuthenticationMethodBookmarkAuthenticationDataGenerationOptions)options completionHandler:(void(^)(NSError *error, OCAuthenticationMethodIdentifier authenticationMethodIdentifier, NSData *authenticationData))completionHandler;

- (void)ocm_authenticateConnection:(OCConnection *)connection withCompletionHandler:(OCAuthenticationMethodAuthenticationCompletionHandler)completionHandler;

- (void)ocm_deauthenticateConnection:(OCConnection *)connection withCompletionHandler:(OCAuthenticationMethodAuthenticationCompletionHandler)completionHandler;

@end

// Block and mock location for every mockable method
typedef void(^OCMockAuthenticationMethodDetectAuthenticationMethodSupportForConnectionBlock)(OCConnection *connection, NSDictionary<NSURL *, OCHTTPRequest *> *serverResponses, OCAuthenticationMethodDetectionOptions options, void(^completionHandler)(OCAuthenticationMethodIdentifier identifier, BOOL supported));
extern OCMockLocation OCMockLocationAuthenticationMethodDetectAuthenticationMethodSupportForConnection;

typedef void(^OCMockAuthenticationMethodGenerateBookmarkAuthenticiationDataWithConnectionBlock)(OCConnection *connection, OCAuthenticationMethodBookmarkAuthenticationDataGenerationOptions options, void(^completionHandler)(NSError *error, OCAuthenticationMethodIdentifier authenticationMethodIdentifier, NSData *authenticationData));
extern OCMockLocation OCMockLocationAuthenticationMethodGenerateBookmarkAuthenticiationDataWithConnection;

typedef void(^OCMockAuthenticationMethodAuthenticateConnectionBlock)(OCConnection *connection, OCAuthenticationMethodAuthenticationCompletionHandler completionHandler);
extern OCMockLocation OCMockLocationAuthenticationMethodAuthenticateConnection;

typedef void(^OCMockAuthenticationMethodDeauthenticateConnectionBlock)(OCConnection *connection, OCAuthenticationMethodAuthenticationCompletionHandler completionHandler);
extern OCMockLocation OCMockLocationAuthenticationMethodDeauthenticateConnection;
