//
//  OCAuthenticationMethod+OCMocking.m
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

#import "OCAuthenticationMethod+OCMocking.h"
#import "NSObject+OCSwizzle.h"

@implementation OCAuthenticationMethod (OCMocking)

+ (void)load
{
	[self addMockLocation:OCMockLocationAuthenticationMethodDetectAuthenticationMethodSupportForConnection
	      forClassSelector:@selector(detectAuthenticationMethodSupportForConnection:withServerResponses:options:completionHandler:)
	      with:@selector(ocm_detectAuthenticationMethodSupportForConnection:withServerResponses:options:completionHandler:)];

	[self addMockLocation:OCMockLocationAuthenticationMethodGenerateBookmarkAuthenticiationDataWithConnection
	      forSelector:@selector(generateBookmarkAuthenticationDataWithConnection:options:completionHandler:)
	      with:@selector(ocm_generateBookmarkAuthenticationDataWithConnection:options:completionHandler:)];

	[self addMockLocation:OCMockLocationAuthenticationMethodAuthenticateConnection
	      forSelector:@selector(authenticateConnection:withCompletionHandler:)
	      with:@selector(ocm_authenticateConnection:withCompletionHandler:)];

	[self addMockLocation:OCMockLocationAuthenticationMethodDeauthenticateConnection
	      forSelector:@selector(deauthenticateConnection:withCompletionHandler:)
	      with:@selector(ocm_deauthenticateConnection:withCompletionHandler:)];
}

+ (void)ocm_detectAuthenticationMethodSupportForConnection:(OCConnection *)connection withServerResponses:(NSDictionary<NSURL *, OCHTTPRequest *> *)serverResponses options:(OCAuthenticationMethodDetectionOptions)options completionHandler:(void(^)(OCAuthenticationMethodIdentifier identifier, BOOL supported))completionHandler
{
	OCMockAuthenticationMethodDetectAuthenticationMethodSupportForConnectionBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationAuthenticationMethodDetectAuthenticationMethodSupportForConnection]) != nil)
	{
		mockBlock(connection, serverResponses, options, completionHandler);
	}
	else
	{
		[self ocm_detectAuthenticationMethodSupportForConnection:connection withServerResponses:serverResponses options:options completionHandler:completionHandler];
	}
}

- (void)ocm_generateBookmarkAuthenticationDataWithConnection:(OCConnection *)connection options:(OCAuthenticationMethodBookmarkAuthenticationDataGenerationOptions)options completionHandler:(void(^)(NSError *error, OCAuthenticationMethodIdentifier authenticationMethodIdentifier, NSData *authenticationData))completionHandler
{
	OCMockAuthenticationMethodGenerateBookmarkAuthenticiationDataWithConnectionBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationAuthenticationMethodGenerateBookmarkAuthenticiationDataWithConnection]) != nil)
	{
		mockBlock(connection, options, completionHandler);
	}
	else
	{
		[self ocm_generateBookmarkAuthenticationDataWithConnection:connection options:options completionHandler:completionHandler];
	}
}

- (void)ocm_authenticateConnection:(OCConnection *)connection withCompletionHandler:(OCAuthenticationMethodAuthenticationCompletionHandler)completionHandler;
{
	OCMockAuthenticationMethodAuthenticateConnectionBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationAuthenticationMethodAuthenticateConnection]) != nil)
	{
		mockBlock(connection, completionHandler);
	}
	else
	{
		[self ocm_authenticateConnection:connection withCompletionHandler:completionHandler];
	}
}

- (void)ocm_deauthenticateConnection:(OCConnection *)connection withCompletionHandler:(OCAuthenticationMethodAuthenticationCompletionHandler)completionHandler;
{
	OCMockAuthenticationMethodDeauthenticateConnectionBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationAuthenticationMethodDeauthenticateConnection]) != nil)
	{
		mockBlock(connection, completionHandler);
	}
	else
	{
		[self ocm_deauthenticateConnection:connection withCompletionHandler:completionHandler];
	}
}

@end

OCMockLocation OCMockLocationAuthenticationMethodDetectAuthenticationMethodSupportForConnection = @"OCAuthenticationMethod.detectAuthenticationMethodSupportForConnection";
OCMockLocation OCMockLocationAuthenticationMethodGenerateBookmarkAuthenticiationDataWithConnection = @"OCAuthenticationMethod.generateBookmarkAuthenticationDataWithConnection";
OCMockLocation OCMockLocationAuthenticationMethodAuthenticateConnection = @"OCAuthenticationMethod.authenticateConnection";
OCMockLocation OCMockLocationAuthenticationMethodDeauthenticateConnection = @"OCAuthenticationMethod.deauthenticateConnection";
