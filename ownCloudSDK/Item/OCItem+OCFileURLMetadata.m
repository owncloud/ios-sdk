//
//  OCItem+OCFileURLMetadata.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 03.10.18.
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

#import "OCItem+OCFileURLMetadata.h"

#import <CoreServices/CoreServices.h>

@implementation OCItem (OCFileURLMetadata)

- (NSError *)updateMetadataFromFileURL:(NSURL *)fileURL
{
	NSNumber *filesize = nil;
	NSString *typeIdentifier = nil;
	NSDate *creationDate = nil,  *lastModified = nil;
	NSError *error = nil;

	[fileURL getResourceValue:&filesize forKey:NSURLFileSizeKey error:&error];
	[fileURL getResourceValue:&creationDate forKey:NSURLCreationDateKey error:&error];
	[fileURL getResourceValue:&lastModified forKey:NSURLContentModificationDateKey error:&error];
	[fileURL getResourceValue:&typeIdentifier forKey:NSURLTypeIdentifierKey error:&error];

	self.creationDate = creationDate;
	self.lastModified = lastModified;
	self.size = filesize.integerValue;

	if (typeIdentifier != nil)
	{
		self.mimeType = ((NSString *)CFBridgingRelease(UTTypeCopyPreferredTagWithClass((__bridge CFStringRef _Nonnull)(typeIdentifier), kUTTagClassMIMEType)));
	}

	return (error);
}

@end
