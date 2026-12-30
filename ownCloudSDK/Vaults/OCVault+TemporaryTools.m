//
//  OCVault+TemporaryTools.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 26.02.25.
//  Copyright © 2025 ownCloud GmbH. All rights reserved.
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

#import "OCVault+TemporaryTools.h"

@implementation OCVault (TemporaryTools)

- (nullable OCVaultTemporaryStorageEraser)createTemporaryUploadContainer:(NSURL ** _Nullable)outURL error:(NSError * _Nullable * _Nullable)outError
{
	NSURL *parentURL = self.temporaryUploadURL;
	NSURL *temporaryDirectoryURL = [parentURL URLByAppendingPathComponent:NSUUID.UUID.UUIDString];
	NSError *error = nil;
	OCVaultTemporaryStorageEraser eraser = nil;

	if ([NSFileManager.defaultManager createDirectoryAtURL:temporaryDirectoryURL withIntermediateDirectories:YES attributes:@{ NSFileProtectionKey : NSFileProtectionCompleteUntilFirstUserAuthentication } error:&error])
	{
		eraser = ^{
			[NSFileManager.defaultManager removeItemAtURL:temporaryDirectoryURL error:NULL];
		};
	}

	if (outURL != NULL) {
		*outURL = (error == nil) ? temporaryDirectoryURL : nil;
	}

	if (outError != NULL) {
		*outError = error;
	}

	return ([eraser copy]);
}

- (nullable OCVaultTemporaryStorageEraser)createTemporaryUploadFileFromData:(NSData *)data name:(NSString *)name url:(NSURL * _Nonnull * _Nullable)outURL error:(NSError * _Nullable * _Nullable)outError
{
	NSURL *containerURL = nil;
	NSError *error = nil;
	OCVaultTemporaryStorageEraser tempFolderEraser;
	OCVaultTemporaryStorageEraser eraser = nil;

	if ((tempFolderEraser = [self createTemporaryUploadContainer:&containerURL error:&error]) != nil)
	{
		NSURL *tempFileURL = [containerURL URLByAppendingPathComponent:name];
		if ([data writeToURL:tempFileURL options:NSDataWritingFileProtectionCompleteUntilFirstUserAuthentication error:&error])
		{
			if (outURL != NULL) {
				*outURL = tempFileURL;
			}
			eraser = tempFolderEraser;
		}
		else
		{
			tempFolderEraser();
		}
	}

	if (outError != NULL) {
		*outError = error;
	}

	return (eraser);
}

@end
