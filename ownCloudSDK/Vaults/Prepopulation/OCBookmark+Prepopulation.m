//
//  OCBookmark+Prepopulation.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 30.06.21.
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

#import "OCBookmark+Prepopulation.h"
#import "OCVault+Prepopulation.h"
#import "NSProgress+OCExtensions.h"
#import "NSError+OCError.h"
#import "OCLogger.h"
#import "OCMacros.h"

@implementation OCBookmark (Prepopulation)

- (NSProgress *)prepopulateWithCompletionHandler:(void(^)(NSError *error))completionHandler
{
	NSProgress *rootProgress = NSProgress.indeterminateProgress;
	OCVault *vault = [[OCVault alloc] initWithBookmark:self];

	rootProgress.localizedDescription = OCLocalizedString(@"Opening vault…",nil);

	[vault openWithCompletionHandler:^(id sender, NSError *error) {
		if (error != nil)
		{
			// Error opening vault
			completionHandler(error);
		}
		else if (rootProgress.cancelled)
		{
			// Cancelled: close and return
			[vault closeWithCompletionHandler:^(id sender, NSError *error) {
				completionHandler(OCError(OCErrorCancelled));
			}];
		}
		else
		{
			// Retrieve infinite PROPFIND
			NSProgress *retrieveProgress;
			NSTimeInterval startTime = NSDate.timeIntervalSinceReferenceDate;

			OCTLog(@[@"Prepop"], @"Starting to retrieve and prepopulate database with items…");

			rootProgress.localizedDescription = OCLocalizedString(@"Retrieving metadata…",nil);

			if ((retrieveProgress = [vault retrieveMetadataWithCompletionHandler:^(NSError * _Nullable retrieveError, OCDAVRawResponse * _Nullable davRawResponse) {
				if (rootProgress.cancelled || (retrieveError != nil))
				{
					// Cancelled or encountered error: close and return
					[vault closeWithCompletionHandler:^(id sender, NSError *error) {
						[vault eraseDavRawResponses];

						completionHandler((retrieveError != nil) ? retrieveError : OCError(OCErrorCancelled));
					}];
				}
				else
				{
					// Populate database
					NSProgress *populateProgress;
					NSTimeInterval prepopulateStartTime = NSDate.timeIntervalSinceReferenceDate;

					OCLogDebug (@"Error=%@, rawResponse.url=%@", retrieveError, davRawResponse.responseDataURL);

					rootProgress.localizedDescription = OCLocalizedString(@"Populating database…",nil);

					OCTLog(@[@"Prepop"], @"Retrieved item metadata in %.0f sec", NSDate.timeIntervalSinceReferenceDate - startTime);

					if ((populateProgress = [vault prepopulateDatabaseWithRawResponse:davRawResponse progressHandler:^(NSUInteger folderCount, NSUInteger fileCount) {
						rootProgress.localizedDescription = [NSString stringWithFormat:OCLocalizedString(@"%lu files in %lu folders",nil), (unsigned long)fileCount, folderCount];
					} completionHandler:^(NSError * _Nullable parseError) {
						// Close and return
						rootProgress.localizedDescription = OCLocalizedString(@"Closing vault…",nil);

						[vault closeWithCompletionHandler:^(id sender, NSError *error) {
							[vault eraseDavRawResponses];

							NSTimeInterval completeTime = NSDate.timeIntervalSinceReferenceDate - startTime;
							NSTimeInterval parseTime = NSDate.timeIntervalSinceReferenceDate - prepopulateStartTime;

							OCTLog(@[@"Prepop"], @"Completed prepolution in %.0f sec (retrieval: %.0f sec, parsing: %.0f sec)", completeTime, (completeTime-parseTime), parseTime);

							completionHandler((parseError != nil) ? parseError : (rootProgress.cancelled ? OCError(OCErrorCancelled) : nil));
						}];
					}]) != nil)
					{
						[rootProgress addChild:populateProgress withPendingUnitCount:50];
					}
				}
			}]) != nil)
			{
				[rootProgress addChild:retrieveProgress withPendingUnitCount:50];
			}
		}
	}];

	return (rootProgress);
}

- (NSProgress *)prepopulateWithStreamCompletionHandler:(void(^)(NSError *error))completionHandler
{
	NSProgress *rootProgress = NSProgress.indeterminateProgress;
	OCVault *vault = [[OCVault alloc] initWithBookmark:self];

	rootProgress.localizedDescription = OCLocalizedString(@"Opening vault…",nil);

	[vault openWithCompletionHandler:^(id sender, NSError *error) {
		if (error != nil)
		{
			// Error opening vault
			completionHandler(error);
		}
		else if (rootProgress.cancelled)
		{
			// Cancelled: close and return
			[vault closeWithCompletionHandler:^(id sender, NSError *error) {
				completionHandler(OCError(OCErrorCancelled));
			}];
		}
		else
		{
			// Retrieve infinite PROPFIND
			NSProgress *retrieveProgress;
			NSTimeInterval startTime = NSDate.timeIntervalSinceReferenceDate;

			OCTLog(@[@"Prepop"], @"Starting to retrieve and prepopulate database with items…");

			rootProgress.localizedDescription = OCLocalizedString(@"Retrieving metadata…",nil);

			if ((retrieveProgress = [vault streamMetadataWithCompletionHandler:^(NSError * _Nullable retrieveError, NSInputStream * _Nullable inputStream, NSString * _Nullable basePath) {
				if (rootProgress.cancelled || (retrieveError != nil))
				{
					// Cancelled or encountered error: close and return
					[vault closeWithCompletionHandler:^(id sender, NSError *error) {
						completionHandler((retrieveError != nil) ? retrieveError : OCError(OCErrorCancelled));
					}];
				}
				else
				{
					// Populate database
					NSProgress *populateProgress;

					OCLogDebug (@"Error=%@, inputStream=%@, basePath=%@", retrieveError, inputStream, basePath);

					rootProgress.localizedDescription = OCLocalizedString(@"Populating database…",nil);

					OCTLog(@[@"Prepop"], @"Retrieved item metadata in %.0f sec", NSDate.timeIntervalSinceReferenceDate - startTime);

					if ((populateProgress = [vault prepopulateDatabaseWithInputStream:inputStream basePath:basePath progressHandler:^(NSUInteger folderCount, NSUInteger fileCount) {
						rootProgress.localizedDescription = [NSString stringWithFormat:OCLocalizedString(@"%lu files in %lu folders",nil), (unsigned long)fileCount, folderCount];
					} completionHandler:^(NSError * _Nullable parseError) {
						// Close and return
						rootProgress.localizedDescription = OCLocalizedString(@"Closing vault…",nil);

						[vault closeWithCompletionHandler:^(id sender, NSError *error) {
							NSTimeInterval completeTime = NSDate.timeIntervalSinceReferenceDate - startTime;

							OCTLog(@[@"Prepop"], @"Completed prepolution in %.0f sec (retrieval + parsing)", completeTime);

							completionHandler((parseError != nil) ? parseError : (rootProgress.cancelled ? OCError(OCErrorCancelled) : nil));
						}];
					}]) != nil)
					{
						[rootProgress addChild:populateProgress withPendingUnitCount:50];
					}
				}
			}]) != nil)
			{
				[rootProgress addChild:retrieveProgress withPendingUnitCount:50];
			}
		}
	}];

	return (rootProgress);
}

@end
