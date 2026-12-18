//
//  OCExtension+License.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 23.08.18.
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

#import "OCExtension+License.h"

@implementation OCExtension (License)

+ (instancetype)licenseExtensionWithIdentifier:(NSString *)identifier bundleOfClass:(Class)class title:(NSString *)title resourceName:(NSString *)resourceName fileExtension:(NSString *)fileExtension
{
	return ([OCExtension licenseExtensionWithIdentifier:identifier bundle:[NSBundle bundleForClass:class] title:title resourceName:resourceName fileExtension:fileExtension]);
}

+ (instancetype)licenseExtensionWithIdentifier:(NSString *)identifier bundle:(NSBundle *)bundle title:(NSString *)title resourceName:(NSString *)resourceName fileExtension:(NSString *)fileExtension
{
	return ([OCExtension extensionWithIdentifier:identifier type:OCExtensionTypeLicense location:nil features:nil objectProvider:^id(OCExtension *extension, OCExtensionContext *context, NSError *__autoreleasing *outError) {
		NSURL *licenseURL;

		if ((licenseURL = [bundle URLForResource:resourceName withExtension:fileExtension]) != nil)
		{
			return (@{
				@"title" : title,
				@"url" : licenseURL
			});
		}

		if (outError != NULL)
		{
			*outError = [NSError errorWithDomain:NSCocoaErrorDomain code:NSFileNoSuchFileError userInfo:nil];
		}

		return (nil);
	}]);
}


@end

OCExtensionType OCExtensionTypeLicense = @"license";
