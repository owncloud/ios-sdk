//
//  OCAuthenticationMethodBasicAuth.m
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

#import "OCAuthenticationMethodBasicAuth.h"
#import "OCAuthenticationMethod+OCTools.h"
#import "NSError+OCError.h"
#import "OCHTTPRequest.h"
#import "OCMacros.h"

static NSString *OCAuthenticationMethodBasicAuthAuthenticationHeaderValueKey = @"BasicAuthString";

@implementation OCAuthenticationMethodBasicAuth

// Automatically register
OCAuthenticationMethodAutoRegister

#pragma mark - Identification
+ (OCAuthenticationMethodType)type
{
	return (OCAuthenticationMethodTypePassphrase);
}

+ (OCAuthenticationMethodIdentifier)identifier
{
	return (OCAuthenticationMethodIdentifierBasicAuth);
}

+ (NSString *)name
{
	return (@"Basic Auth");
}

#pragma mark - Authentication Data Tools
+ (NSDictionary *)_decodedAuthenticationData:(NSData *)authenticationData
{
	if (authenticationData == nil)
	{
		return (nil);
	}

	return ([NSPropertyListSerialization propertyListWithData:authenticationData options:NSPropertyListImmutable format:NULL error:NULL]);
}

+ (NSData *)authenticationDataForUsername:(NSString *)userName passphrase:(NSString *)passPhrase authenticationHeaderValue:(NSString **)outAuthenticationHeaderValue error:(NSError **)outError
{
	NSError *error = nil;
	NSString *authenticationHeaderValue;
	NSDictionary *authenticationDict;
	NSData *authenticationData = nil;

	// Generate value for "Authentication" HTTP header
	if ((authenticationHeaderValue = [OCAuthenticationMethod basicAuthorizationValueForUsername:userName passphrase:passPhrase]) != nil)
	{
		authenticationDict = @{
			OCAuthenticationMethodUsernameKey   : userName,
			OCAuthenticationMethodPassphraseKey : passPhrase,

			// Store
			OCAuthenticationMethodBasicAuthAuthenticationHeaderValueKey : authenticationHeaderValue
		};

		// Generate authentication data (== bplist representation of authenticationDict)
		authenticationData = [NSPropertyListSerialization dataWithPropertyList:authenticationDict format:NSPropertyListBinaryFormat_v1_0 options:0 error:&error];
	}
	else
	{
		error = OCError(OCErrorInternal);
	}

	if (outAuthenticationHeaderValue != NULL)
	{
		*outAuthenticationHeaderValue = authenticationHeaderValue;
	}

	if (outError != NULL)
	{
		*outError = error;
	}

	return (authenticationData);
}

#pragma mark - Authentication Data Access
+ (id)_objectForKey:(NSString *)key inAuthenticationData:(NSData *)authenticationData
{
	id authObject = nil;

	if (authenticationData != nil)
	{
		NSDictionary *authDataDict;

		if ((authDataDict = [OCAuthenticationMethodBasicAuth _decodedAuthenticationData:authenticationData]) != nil)
		{
			return (authDataDict[key]);
		}
	}

	return (authObject);
}

+ (NSString *)userNameFromAuthenticationData:(NSData *)authenticationData
{
	return ([self _objectForKey:OCAuthenticationMethodUsernameKey inAuthenticationData:authenticationData]);
}

+ (NSString *)passPhraseFromAuthenticationData:(NSData *)authenticationData
{
	return ([self _objectForKey:OCAuthenticationMethodPassphraseKey inAuthenticationData:authenticationData]);
}

#pragma mark - Authentication Method Detection
+ (NSArray<OCHTTPRequest *> *)detectionRequestsForConnection:(OCConnection *)connection options:(nullable OCAuthenticationMethodDetectionOptions)options
{
	if (OCTypedCast(options[OCAuthenticationMethodSkipWWWAuthenticateChecksKey], NSNumber).boolValue)
	{
 		// Skip if WWW-Authenticate checks are not allowed
 		return @[];
	}

	return ([self detectionRequestsBasedOnWWWAuthenticateMethod:@"Basic" forConnection:connection]);
}

+ (void)detectAuthenticationMethodSupportForConnection:(OCConnection *)connection withServerResponses:(NSDictionary<NSURL *, OCHTTPRequest *> *)serverResponses options:(OCAuthenticationMethodDetectionOptions)options completionHandler:(void(^)(OCAuthenticationMethodIdentifier identifier, BOOL supported))completionHandler
{
	if (OCTypedCast(options[OCAuthenticationMethodSkipWWWAuthenticateChecksKey], NSNumber).boolValue)
	{
		// Skip if WWW-Authenticate checks are not allowed
		completionHandler(self.identifier, NO);
		return;
	}

	[self detectAuthenticationMethodSupportBasedOnWWWAuthenticateMethod:@"Basic" forConnection:connection withServerResponses:serverResponses completionHandler:completionHandler];
}

#pragma mark - Authentication / Deauthentication ("Login / Logout")
- (NSDictionary<NSString *, NSString *> *)authorizationHeadersForConnection:(OCConnection *)connection error:(NSError **)outError
{
	NSString *authorizationHeaderValue;

	if ((authorizationHeaderValue = [self cachedAuthenticationSecretForConnection:connection]) != nil)
	{
		return (@{
			OCHTTPHeaderFieldNameAuthorization : authorizationHeaderValue
		});
	}

	return (nil);
}

#pragma mark - Authentication Secret Caching
- (id)loadCachedAuthenticationSecretForConnection:(OCConnection *)connection
{
	NSData *authenticationData = connection.bookmark.authenticationData;

	_cachedAuthenticationDataID = [self.class authenticationDataIDForAuthenticationData:authenticationData];
	
	NSDictionary *authDataDict = [OCAuthenticationMethodBasicAuth _decodedAuthenticationData:authenticationData];

	return (authDataDict[OCAuthenticationMethodBasicAuthAuthenticationHeaderValueKey]);
}

#pragma mark - Handle responses before they are delivered to the request senders
- (NSError *)handleRequest:(OCHTTPRequest *)request response:(OCHTTPResponse *)response forConnection:(OCConnection *)connection withError:(NSError *)error
{
	if (response.status.code == OCHTTPStatusCodeUNAUTHORIZED)
	{
		// If a request returns with an UNAUTHORIZED status code, treat it as an authentication data known invalid date
		[self willChangeValueForKey:@"authenticationDataKnownInvalidDate"];
		self->_authenticationDataKnownInvalidDate = [NSDate new];
		[self didChangeValueForKey:@"authenticationDataKnownInvalidDate"];
	}

	return ([super handleRequest:request response:response forConnection:connection withError:error]);
}

#pragma mark - Generate bookmark authentication data
- (void)generateBookmarkAuthenticationDataWithConnection:(OCConnection *)connection options:(OCAuthenticationMethodBookmarkAuthenticationDataGenerationOptions)options completionHandler:(void(^)(NSError *error, OCAuthenticationMethodIdentifier authenticationMethodIdentifier, NSData *authenticationData))completionHandler
{
	NSString *userName, *passPhrase;
	
	if (completionHandler==nil) { return; }
	
	if (((userName = options[OCAuthenticationMethodUsernameKey]) != nil) && ((passPhrase = options[OCAuthenticationMethodPassphraseKey]) != nil) && (connection!=nil))
	{
		NSError *error = nil;
		NSString *authenticationHeaderValue=nil;
		NSData *authenticationData;

		// Generate authentication data (== bplist representation of authenticationDict)
		if ((authenticationData = [[self class] authenticationDataForUsername:userName passphrase:passPhrase authenticationHeaderValue:&authenticationHeaderValue error:&error]) != nil)
		{
			// Test credentials using connection before calling completionHandler; relay result of check
			OCHTTPRequest *request;

			request = [OCHTTPRequest requestWithURL:[connection URLForEndpoint:OCConnectionEndpointIDCapabilities options:nil]];
			[request setValue:@"json" forParameter:@"format"];

			[request setValue:authenticationHeaderValue forHeaderField:OCHTTPHeaderFieldNameAuthorization];

			[connection sendRequest:request ephermalCompletionHandler:^(OCHTTPRequest *request, OCHTTPResponse *response, NSError *error) {
				if (error != nil)
				{
					OCErrorAddDateFromResponse(error, response);
					completionHandler(error, OCAuthenticationMethodIdentifierBasicAuth, nil);
				}
				else
				{
					BOOL authorizationFailed = YES;
					NSError *error = nil;

					if (response.status.isSuccess)
					{
						NSError *error = nil;
						NSDictionary *capabilitiesDict;

						if ((capabilitiesDict = [response bodyConvertedDictionaryFromJSONWithError:&error]) != nil)
						{
							if ([capabilitiesDict valueForKeyPath:@"ocs.data"] != nil)
							{
								authorizationFailed = NO;
							}
						}
					}
					else if (response.status.isRedirection)
					{
						NSURL *responseRedirectURL;

						if ((responseRedirectURL = response.redirectURL) != nil)
						{
							NSURL *alternativeBaseURL;

							if ((alternativeBaseURL = [connection extractBaseURLFromRedirectionTargetURL:responseRedirectURL originalURL:request.url fallbackToRedirectionTargetURL:YES]) != nil)
							{
								error = OCErrorWithInfo(OCErrorAuthorizationRedirect, @{ OCAuthorizationMethodAlternativeServerURLKey : alternativeBaseURL });
							}
						}
					}

					if (authorizationFailed)
					{
						if (error == nil)
						{
							error = OCError(OCErrorAuthorizationFailed);
						}

						OCErrorAddDateFromResponse(error, response);

						completionHandler(error, OCAuthenticationMethodIdentifierBasicAuth, nil);
					}
					else
					{
						completionHandler(nil, OCAuthenticationMethodIdentifierBasicAuth, authenticationData);
					}
				}
			}];
		}
		else
		{
			completionHandler(error, OCAuthenticationMethodIdentifierBasicAuth, nil);
		}
	}
	else
	{
		completionHandler(OCError(OCErrorInsufficientParameters), OCAuthenticationMethodIdentifierBasicAuth, nil);
	}
}

@end

OCAuthenticationMethodIdentifier OCAuthenticationMethodIdentifierBasicAuth = @"com.owncloud.basicauth";
