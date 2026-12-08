//
//  OCServerLocatorWebFinger.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 08.11.21.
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

#import "OCServerLocatorWebFinger.h"
#import "OCHTTPRequest.h"
#import "OCMacros.h"
#import "NSError+OCError.h"
#import "OCExtensionManager.h"
#import "OCExtension+ServerLocator.h"

NSString *OCServerLocatorWebFingerRelServerInstance = @"http://webfinger.owncloud/rel/server-instance";

@implementation OCServerLocatorWebFinger

+ (void)load
{
	[OCExtensionManager.sharedExtensionManager addExtension:[OCExtension serverLocatorExtensionWithIdentifier:OCServerLocatorIdentifierWebFinger locations:@[] metadata:@{
		OCExtensionMetadataKeyDescription : [NSString stringWithFormat:@"Locate server via Webfinger service-instance relation (%@) using the entered/provided server URL", OCServerLocatorWebFingerRelServerInstance]
	} provider:^OCServerLocator * _Nullable(OCExtension * _Nonnull extension, OCExtensionContext * _Nonnull context, NSError * _Nullable __autoreleasing * _Nullable error) {
		return ([self new]);
	}]];
}

- (NSError *)locate
{
	NSURL *webFingerURL = [self.url URLByAppendingPathComponent:@".well-known/webfinger" isDirectory:NO];
	OCHTTPRequest *webFingerRequest = [OCHTTPRequest requestWithURL:webFingerURL];

	webFingerRequest.method = OCHTTPMethodGET;
	[webFingerRequest setValue:[@"acct:" stringByAppendingString:self.userName] forParameter:@"resource"];
	[webFingerRequest setValue:OCServerLocatorWebFingerRelServerInstance forParameter:@"rel"];

	NSError *error = self.requestSender(webFingerRequest);

	if (error == nil)
	{
		NSError *jsonError = nil;
		NSDictionary *jsonResponseDict = nil;
		OCHTTPResponse *response = webFingerRequest.httpResponse;

		if ((jsonResponseDict = [response bodyConvertedDictionaryFromJSONWithError:&jsonError]) == nil)
		{
			// Return JSON parse error
			return (jsonError);
		}
		else
		{
			if (!response.status.isSuccess)
			{
				// Return HTTP status error
				if (response.status.code == OCHTTPStatusCodeNOT_FOUND)
				{
					return (OCError(OCErrorUnknownUser));
				}

				return (response.status.error);
			}
			else
			{
				// Parse WebFinger response
				NSArray<NSDictionary<NSString *, id> *> *links;

				// Look for OCServerLocatorWebFingerRelServerInstance rel and extract the href
				if ((links = OCTypedCast(jsonResponseDict[@"links"], NSArray) ) != nil)
				{
					for (NSDictionary<NSString *, id> *linkDict in links)
					{
						if ([linkDict isKindOfClass:NSDictionary.class])
						{
							if ([linkDict[@"rel"] isEqual:OCServerLocatorWebFingerRelServerInstance])
							{
								NSString *href;

								if ((href = OCTypedCast(linkDict[@"href"], NSString)) != nil)
								{
									self.url = [NSURL URLWithString:href];

									return(nil);
								}
							}
						}
					}
				}

				// No matches found
				return (OCError(OCErrorWebFingerLacksServerInstanceRelation));
			}
		}
	}

	// Return HTTP error
	return (error);
}

@end

OCServerLocatorIdentifier OCServerLocatorIdentifierWebFinger = @"web-finger";
