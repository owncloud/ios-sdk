//
//  NSError+OCISError.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 19.09.22.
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

#import "NSError+OCISError.h"
#import "OCMacros.h"

@implementation NSError (OCISError)

+ (nullable NSError *)errorFromOCISErrorDictionary:(NSDictionary<NSString *, NSString *> *)ocisErrorDict underlyingError:(nullable NSError *)underlyingError
{
	NSError *error = nil;

	if ([ocisErrorDict isKindOfClass:NSDictionary.class])
	{
		NSString *ocisCode;

		if ((ocisCode = OCTypedCast(ocisErrorDict[@"code"], NSString)) != nil)
		{
			NSMutableDictionary<NSErrorUserInfoKey, id> *errorUserInfo = [NSMutableDictionary new];
			NSString *message = nil;
			OCError errorCode = OCErrorUnknown;

			errorUserInfo[OCOcisErrorCodeKey] = ocisCode;

			if ((message = OCTypedCast(ocisErrorDict[@"message"], NSString)) != nil)
			{
				errorUserInfo[NSLocalizedDescriptionKey] = message;
			}

			// via https://owncloud.dev/services/app-registry/apps/
			if ([ocisCode isEqual:@"RESOURCE_NOT_FOUND"])
			{
				errorCode = OCErrorResourceNotFound;
			}

			// via https://owncloud.dev/services/app-registry/apps/
			if ([ocisCode isEqual:@"INVALID_PARAMETER"])
			{
				errorCode = OCErrorInvalidParameter;
			}

			if ([ocisCode isEqual:@"TOO_EARLY"])
			{
				errorCode = OCErrorItemProcessing;
			}

			if (underlyingError != nil)
			{
				errorUserInfo[NSUnderlyingErrorKey] = underlyingError;
			}

			error = [NSError errorWithDomain:OCErrorDomain code:errorCode userInfo:errorUserInfo];
		}
	}

	if (error == nil)
	{
		error = underlyingError;
	}

	return (error);
}

@end

NSErrorUserInfoKey OCOcisErrorCodeKey = @"ocisErrorCode";
