//
//  OCConnection+OCMocking.m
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

#import "OCConnection+OCMocking.h"
#import "NSObject+OCSwizzle.h"

@implementation OCConnection (OCMocking)

+ (void)load
{
	[self addMockLocation:OCMockLocationOCConnectionPrepareForSetupWithOptions
		  forSelector:@selector(prepareForSetupWithOptions:completionHandler:)
			 with:@selector(ocm_prepareForSetupWithOptions:completionHandler:)];

	[self addMockLocation:OCMockLocationOCConnectionGenerateAuthenticationDataWithMethod
		  forSelector:@selector(generateAuthenticationDataWithMethod:options:completionHandler:)
			 with:@selector(ocm_generateAuthenticationDataWithMethod:options:completionHandler:)];

	[self addMockLocation:OCMockLocationOCConnectionConnectWithCompletionHandler
		  forSelector:@selector(connectWithCompletionHandler:)
			 with:@selector(ocm_connectWithCompletionHandler:)];
			 
	[self addMockLocation:OCMockLocationOCConnectionDisconnectWithCompletionHandlerInvalidate forSelector:@selector(disconnectWithCompletionHandler:invalidate:)
			 with:@selector(ocm_disconnectWithCompletionHandler:invalidate:)];
}

- (void)ocm_prepareForSetupWithOptions:(NSDictionary<NSString *, id> *)options completionHandler:(void(^)(OCIssue *issue, NSURL *suggestedURL, NSArray <OCAuthenticationMethodIdentifier> *supportedMethods, NSArray <OCAuthenticationMethodIdentifier> *preferredAuthenticationMethods))completionHandler
{
	OCMockOCConnectionPrepareForSetupWithOptionsBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationOCConnectionPrepareForSetupWithOptions]) != nil)
	{
		mockBlock(self, options, completionHandler);
	}
	else
	{
		[self ocm_prepareForSetupWithOptions:options completionHandler:completionHandler];
	}
}

- (void)ocm_generateAuthenticationDataWithMethod:(OCAuthenticationMethodIdentifier)methodIdentifier options:(OCAuthenticationMethodBookmarkAuthenticationDataGenerationOptions)options completionHandler:(void(^)(NSError *error, OCAuthenticationMethodIdentifier authenticationMethodIdentifier, NSData *authenticationData))completionHandler
{
	OCMockOCConnectionGenerateAuthenticationDataWithMethodBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationOCConnectionGenerateAuthenticationDataWithMethod]) != nil)
	{
		mockBlock(self, methodIdentifier, options, completionHandler);
	}
	else
	{
		[self ocm_generateAuthenticationDataWithMethod:methodIdentifier options:options completionHandler:completionHandler];
	}
}

- (NSProgress *)ocm_connectWithCompletionHandler:(void (^)(NSError *, OCIssue *))completionHandler
{
	OCMockOCConnectionConnectWithCompletionHandlerBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationOCConnectionConnectWithCompletionHandler]) != nil)
	{
		return (mockBlock(self, completionHandler));
	}
	else
	{
		return ([self ocm_connectWithCompletionHandler:completionHandler]);
	}
}

- (void)ocm_disconnectWithCompletionHandler:(dispatch_block_t)completionHandler invalidate:(BOOL)invalidateConnection
{
	OCMockOCConnectionDisconnectWithCompletionHandlerBlock mockBlock;

	if ((mockBlock = [[OCMockManager sharedMockManager] mockingBlockForLocation:OCMockLocationOCConnectionDisconnectWithCompletionHandlerInvalidate]) != nil)
	{
		mockBlock(self, completionHandler, invalidateConnection);
	}
	else
	{
		[self ocm_disconnectWithCompletionHandler:completionHandler invalidate:invalidateConnection];
	}
}

OCMockLocation OCMockLocationOCConnectionPrepareForSetupWithOptions = @"OCConnection.prepareForSetupWithOptions";
OCMockLocation OCMockLocationOCConnectionGenerateAuthenticationDataWithMethod = @"OCConnection.generateAuthenticationDataWithMethod";

OCMockLocation OCMockLocationOCConnectionConnectWithCompletionHandler = @"OCConnection.connectWithCompletionHandler";
OCMockLocation OCMockLocationOCConnectionDisconnectWithCompletionHandlerInvalidate = @"OCConnection.disconnectWithCompletionHandlerInvalidate";

@end
