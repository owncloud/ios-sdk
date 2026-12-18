//
//  OCResourceSourceURLItems.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 07.09.22.
//  Copyright © 2022 ownCloud GmbH. All rights reserved.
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

#import "OCResourceSourceURLItems.h"
#import "OCResourceRequestURLItem.h"

@implementation OCResourceSourceURLItems

- (OCResourceType)type
{
	return (OCResourceTypeURLItem);
}

- (OCResourceSourceIdentifier)identifier
{
	return (OCResourceSourceIdentifierURLItem);
}

- (OCResourceQuality)qualityForRequest:(OCResourceRequest *)request
{
	if ([request isKindOfClass:OCResourceRequestURLItem.class] && [request.reference isKindOfClass:NSURL.class])
	{
		if (OCTypedCast(request.reference, NSURL) != nil)
		{
			return (OCResourceQualityNormal);
		}
	}

	return (OCResourceQualityNone);
}

- (void)provideResourceForRequest:(OCResourceRequest *)request resultHandler:(OCResourceSourceResultHandler)resultHandler
{
	OCResourceRequestURLItem *urlItemRequest;
	NSURL *url;

	if (((urlItemRequest = OCTypedCast(request, OCResourceRequestURLItem)) != nil) &&
	    ((url = OCTypedCast(urlItemRequest.reference, NSURL)) != nil))
	{
		OCResourceSourceURLItems *weakSelf = self;

		[super provideResourceForRequest:urlItemRequest url:url eTag:nil customizeRequest:^OCHTTPRequest * _Nonnull(OCHTTPRequest * _Nonnull httpRequest) {
			// Cancel connection on certificate errors, do not prompt user (addresses https://github.com/owncloud/core/issues/40953#issuecomment-1695979509)
			// Temporary solution, to be superseded by implementation of https://github.com/owncloud/ios-app/issues/1176
			httpRequest.ephermalRequestCertificateProceedHandler = ^(OCHTTPRequest * _Nonnull request, OCCertificate * _Nonnull certificate, OCCertificateValidationResult validationResult, NSError * _Nonnull certificateValidationError, OCConnectionCertificateProceedHandler  _Nonnull proceedHandler) {
				if ((validationResult == OCCertificateValidationResultPassed) || (validationResult == OCCertificateValidationResultUserAccepted))
				{
					proceedHandler(YES, certificateValidationError);
				}
				else
				{
					OCWLogWarning(@"Cancelled request to %@ due to certificate issue (validation=%lu, error=%@)", request.url, validationResult, certificateValidationError);
					proceedHandler(NO, nil);
				}
			};

			return (httpRequest);
		} resultHandler:resultHandler];

		return;
	}

	resultHandler(OCError(OCErrorInsufficientParameters), nil);
}

@end

OCResourceSourceIdentifier OCResourceSourceIdentifierURLItem = @"core.urlItem";
