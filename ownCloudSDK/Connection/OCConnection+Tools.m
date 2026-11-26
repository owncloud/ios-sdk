//
//  OCConnection+Tools.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 01.03.18.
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

#import "OCConnection.h"
#import "OCConnection+GraphAPI.h"

@implementation OCConnection (Tools)

#pragma mark - Endpoints
- (NSString *)pathForEndpoint:(OCConnectionEndpointID)endpoint
{
	if (endpoint != nil)
	{
		NSString *endpointPath = nil;

		if ([endpoint isEqualToString:OCConnectionEndpointIDWebDAVRoot])
		{
			endpointPath = [self classSettingForOCClassSettingsKey:OCConnectionEndpointIDWebDAV];

			NSString *userName = _loggedInUser.userName; 			// User name from the active connection
			if (userName == nil) { userName = _bookmark.user.userName; } 	// User name from a previous connection
			if (userName == nil) { userName = _bookmark.userName; }		// User name from authentication data. !! WARNING: Can differ from _loggedInUser.userName and _bookmark.user.userName (see https://github.com/owncloud/enterprise/issues/4924), i.e. "user123" instead of "user123@some.org"). !!

			if (userName != nil)
			{
				endpointPath = [endpointPath stringByAppendingPathComponent:userName];
			}
			else
			{
				OCLogError(@"Could not generate path for endpoint %@ because the username is missing", endpoint);
				endpointPath = nil;
			}
		}
		else if ([endpoint isEqual:OCConnectionEndpointIDAppProviderList])
		{
			endpointPath = self.capabilities.latestSupportedAppProvider.appsURLPath;
		}
		else if ([endpoint isEqual:OCConnectionEndpointIDAppProviderNew])
		{
			endpointPath = self.capabilities.latestSupportedAppProvider.createURLPath;
		}
		else if ([endpoint isEqual:OCConnectionEndpointIDAppProviderOpen])
		{
			endpointPath = self.capabilities.latestSupportedAppProvider.openURLPath;
		}
		else if ([endpoint isEqual:OCConnectionEndpointIDAppProviderOpenWeb])
		{
			endpointPath = self.capabilities.latestSupportedAppProvider.openWebURLPath;
		}
		else
		{
			endpointPath = [self classSettingForOCClassSettingsKey:endpoint];
		}

		if (self.isKiteworksServer && ![endpoint isEqual:OCConnectionEndpointIDWellKnown]) {
			endpointPath = [@"kwdav" stringByAppendingPathComponent:endpointPath];
		}

		return (endpointPath);
	}
	
	return (nil);
}

- (NSURL *)URLForEndpoint:(OCConnectionEndpointID)endpoint options:(NSDictionary <OCConnectionEndpointURLOption,id> *)options
{
	NSString *endpointPath;
	NSURL *alternativeBaseURL = nil;

	if (options[OCAuthenticationMethodWebFingerAlternativeIDPKey] != nil)
	{
		if ([endpoint isEqual:OCConnectionEndpointIDWellKnown])
		{
			alternativeBaseURL = options[OCAuthenticationMethodWebFingerAlternativeIDPKey];
		}
	}

	if ([endpoint isEqual:OCConnectionEndpointIDPreview])
	{
		endpoint = OCConnectionEndpointIDWebDAVRoot;

		/*
		// Temporary fix for https://github.com/owncloud/ocis/issues/3558
		
		OCDriveID driveID;

		driveID = options[OCConnectionEndpointURLOptionDriveID];
		driveID = OCDriveIDUnwrap(driveID);

		if (driveID != nil)
		{
			NSURL *webdavRootURL;

			if ((webdavRootURL = [self URLForEndpoint:OCConnectionEndpointIDWebDAVRoot options:options]) != nil)
			{
				// Insert "remote.php" at beginning of URL path
				// - works:
				// 	https://localhost:9200/remote.php/dav/spaces/480d46a8-4b90-41ca-83bc-a22382197355/IMG_0005.JPG?scalingup=0&preview=1&a=1&c=35b2f49cf8d94c365e6b47da2c2a561e&x=36&y=36
				// - doesn't work:
				// 	https://localhost:9200		 /dav/spaces/d9cc2f67-fff8-4c67-81e9-072fc8db8628/.space/readme.md?y=180&preview=1&scalingup=0&x=180&c=%22462b38a361467dfb230981813803d9bf%22&a=1
				NSURLComponents *components = [[NSURLComponents alloc] initWithURL:webdavRootURL resolvingAgainstBaseURL:YES];

				components.path = [@"/remote.php" stringByAppendingString:components.path];

				webdavRootURL = components.URL;
			}

			return (webdavRootURL);
		}
		else
		{
			endpoint = OCConnectionEndpointIDWebDAVRoot;
		}
		*/
	}

	if ((endpointPath = [self pathForEndpoint:endpoint]) != nil)
	{
		NSURL *url = [self URLForEndpointPath:endpointPath withAlternativeURL:alternativeBaseURL];

		if ([endpoint isEqualToString:OCConnectionEndpointIDWellKnown])
		{
			NSString *subPath;

			if ((subPath = options[OCConnectionEndpointURLOptionWellKnownSubPath]) != nil)
			{
				url = [url URLByAppendingPathComponent:subPath isDirectory:NO];
			}
		}

		if ([endpoint isEqualToString:OCConnectionEndpointIDWebDAVRoot])
		{
			OCDriveID driveID;

			if (((driveID = options[OCConnectionEndpointURLOptionDriveID]) != nil) && ![driveID isKindOfClass:NSNull.class])
			{
				OCDrive *drive;

				if ((drive = [self driveWithID:driveID]) == nil)
				{
					OCTLogError(@[@"Drives"], @"Path for WebDAV endpoint for driveID %@ could not be generated: unknown drive", driveID);
					return (nil);
				}

				if (drive.davRootURL == nil)
				{
					OCTLogError(@[@"Drives"], @"Path for WebDAV endpoint for drive %@ could not be generated: unknown davRootURL", drive);
					return (nil);
				}

				url = drive.davRootURL;
			}
		}

		if ([endpoint isEqualToString:OCConnectionEndpointIDWebDAV] && (options == nil))
		{
			// Ensure WebDAV endpoint path is slash-terminated
			if (![url.absoluteString hasSuffix:@"/"])
			{
				url = [NSURL URLWithString:[url.absoluteString stringByAppendingString:@"/"]];
			}
		}

		return (url);
	}
	else
	{
		OCLogError(@"Path for endpoint %@ with options %@ could not be generated", endpoint, options);
	}

	return (nil);
}

- (NSURL *)URLForEndpointPath:(OCPath)endpointPath withAlternativeURL:(nullable NSURL *)alternativeURL
{
	NSURL *bookmarkURL = (alternativeURL != nil) ? alternativeURL : _bookmark.url;

	if (endpointPath != nil)
	{
		if ([endpointPath hasPrefix:@"/"]) // Absolute path
		{
			// Remove leading "/"
			endpointPath = [endpointPath substringFromIndex:1];

			// Strip subpaths from bookmarkURL
			while ((![[bookmarkURL path] isEqual:@"/"]) && (![[bookmarkURL path] isEqual:@""]))
			{
				bookmarkURL = [bookmarkURL URLByDeletingLastPathComponent];
			};
		}

		return ([[bookmarkURL URLByAppendingPathComponent:endpointPath] absoluteURL]);
	}
	
	return (bookmarkURL);
}


#pragma mark - Base URL Extract
- (NSURL *)extractBaseURLFromRedirectionTargetURL:(NSURL *)inRedirectionTargetURL originalURL:(NSURL *)inOriginalURL fallbackToRedirectionTargetURL:(BOOL)fallbackToRedirectionTargetURL
{
	return ([[self class] extractBaseURLFromRedirectionTargetURL:inRedirectionTargetURL originalURL:inOriginalURL originalBaseURL:[_bookmark.url absoluteURL] fallbackToRedirectionTargetURL:(BOOL)fallbackToRedirectionTargetURL]);
}

+ (NSURL *)extractBaseURLFromRedirectionTargetURL:(NSURL *)inRedirectionTargetURL originalURL:(NSURL *)inOriginalURL originalBaseURL:(NSURL *)inOriginalBaseURL fallbackToRedirectionTargetURL:(BOOL)fallbackToRedirectionTargetURL
{
	NSURL *originalBaseURL = [inOriginalBaseURL absoluteURL];
	NSURL *originalURL = [inOriginalURL absoluteURL];
	NSURL *redirectionTargetURL = [inRedirectionTargetURL absoluteURL];

	// Find root from redirects based on https://github.com/owncloud/administration/blob/master/redirectServer/Readme.md

	if ((originalBaseURL!=nil) && (originalURL!=nil))
	{
		if ((originalURL.path!=nil) && (originalBaseURL.path!=nil))
		{
			if ([originalURL.path hasPrefix:originalBaseURL.path])
			{
				NSString *endpointPath = [originalURL.path substringFromIndex:originalBaseURL.path.length];
				
				if (endpointPath.length > 1)
				{
					NSRange endpointPathRange = [redirectionTargetURL.absoluteString rangeOfString:endpointPath];
					
					if (endpointPathRange.location != NSNotFound)
					{
						// redirectURL replicates the path originally targeted URL
						return ([NSURL URLWithString:[redirectionTargetURL.absoluteString substringToIndex:endpointPathRange.location]]);
					}
				}
			}
		}
	}

	// Strip common suffixes from redirectionTargetURL
	if (fallbackToRedirectionTargetURL)
	{
		if ([redirectionTargetURL.lastPathComponent isEqual:@"status.php"])
		{
			redirectionTargetURL = redirectionTargetURL.URLByDeletingLastPathComponent;
		}

		// Fallback to redirectionTargetURL
		return (redirectionTargetURL);
	}

	return(nil);
}

#pragma mark - Safe upgrades
+ (BOOL)isAlternativeBaseURL:(NSURL *)alternativeBaseURL safeUpgradeForPreviousBaseURL:(NSURL *)baseURL
{
	if ((alternativeBaseURL!=nil) && (baseURL!=nil))
	{
		return (([alternativeBaseURL.host isEqual:baseURL.host]) &&
			([alternativeBaseURL.path isEqual:baseURL.path]) &&
			([baseURL.scheme isEqual:@"http"] && [alternativeBaseURL.scheme isEqual:@"https"]));
	}
	
	return(NO);
}

@end
