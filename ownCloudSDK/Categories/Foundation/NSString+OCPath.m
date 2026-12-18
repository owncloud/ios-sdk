//
//  NSString+OCPath.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 17.06.18.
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

#import "NSString+OCPath.h"

@implementation NSString (OCPath)

- (OCPath)parentPath
{
	return ([[self stringByDeletingLastPathComponent] normalizedDirectoryPath]);
}

- (BOOL)isRootPath
{
	return ([self isEqualToString:@"/"]);
}

- (OCPath)normalizedDirectoryPath
{
	if (![self hasSuffix:@"/"])
	{
		return ([self stringByAppendingString:@"/"]);
	}

	return (self);
}

- (OCPath)normalizedFilePath
{
	if ([self hasSuffix:@"/"])
	{
		return ([self substringWithRange:NSMakeRange(0, self.length-1)]);
	}

	return (self);
}

- (OCItemType)itemTypeByPath
{
	return ([self hasSuffix:@"/"] ? OCItemTypeCollection : OCItemTypeFile);
}

- (OCPath)normalizedPathForItemType:(OCItemType)itemType
{
	switch (itemType)
	{
		case OCItemTypeCollection:
			return ([self normalizedDirectoryPath]);
		break;

		case OCItemTypeFile:
			return ([self normalizedFilePath]);
		break;
	}

	return (self);
}

- (OCPath)pathForSubdirectoryWithName:(NSString *)subDirectoryName
{
	return ([[self stringByAppendingPathComponent:subDirectoryName] normalizedDirectoryPath]);
}

- (BOOL)isUnnormalizedPath
{
	NSArray<NSString *> *pathComponents = [self componentsSeparatedByString:@"/"];
	NSUInteger idx = 0;

	if (![self hasPrefix:@"/"])
	{
		return (YES);
	}

	for (NSString *pathComponent in pathComponents)
	{
		if (([pathComponent isEqual:@""] && (idx!=0) && (idx!=(pathComponents.count-1))) || // Multi-slash "//"
 		    [pathComponent isEqual:@"."] || [pathComponent isEqual:@".."]) // ".." or "."
		{
			return (YES);
		}

		idx++;
	}

	return (NO);
}

- (BOOL)isNormalizedDirectoryPath
{
	return (![self isUnnormalizedPath] && [self hasSuffix:@"/"]);
}

@end
