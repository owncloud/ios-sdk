//
//  NSString+TUSMetadata.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 29.04.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

#import "NSString+TUSMetadata.h"

@implementation NSString (TUSMetadata)

+ (nullable OCTUSMetadataString)stringFromTUSMetadata:(nullable OCTUSMetadata)metadata
{
	NSMutableString *mdString = nil;

	if (metadata.count > 0)
	{
		mdString = [NSMutableString new];

		[metadata enumerateKeysAndObjectsUsingBlock:^(NSString * _Nonnull key, NSString * _Nonnull value, BOOL * _Nonnull stop) {
			if (![value isEqual:OCTUSMetadataNilValue])
			{
				NSString *base64EncodedValue;

				if ((base64EncodedValue = [[value dataUsingEncoding:NSUTF8StringEncoding] base64EncodedStringWithOptions:0]) != nil)
				{
					[mdString appendFormat:(mdString.length > 0) ? @",%@ %@" : @"%@ %@", key, base64EncodedValue];
				}
			}
			else
			{
				[mdString appendFormat:(mdString.length > 0) ? @",%@" : @"%@", key];
			}
		}];
	}

	return (mdString);
}

- (OCTUSMetadata)tusMetadata
{
	NSMutableDictionary<NSString*,NSString*> *metadata = nil;
	NSArray<NSString *> *keyValuePairs = [self componentsSeparatedByString:@","];

	if ((keyValuePairs != nil) && (keyValuePairs.count > 0))
	{
		metadata = [NSMutableDictionary new];

		for (NSString *keyValuePair in keyValuePairs)
		{
			NSArray<NSString *> *splitPair = [keyValuePair componentsSeparatedByString:@" "];
			NSString *splitPairKey = splitPair[0];
			NSString *splitPairValue = nil;

			if (splitPair.count == 1)
			{
				splitPairValue = OCTUSMetadataNilValue;
			}
			else
			{
				NSString *base64EncodedValue;

				if ((base64EncodedValue = splitPair[1]) != nil)
				{
					NSData *utf8Value = [[NSData alloc] initWithBase64EncodedString:base64EncodedValue options:NSDataBase64DecodingIgnoreUnknownCharacters];
					splitPairValue = [[NSString alloc] initWithData:utf8Value encoding:NSUTF8StringEncoding];
				}
			}

			metadata[splitPairKey] = splitPairValue;
		}
	}

	return (metadata);
}

@end

NSString *OCTUSMetadataNilValue = @"";

OCTUSMetadataKey OCTUSMetadataKeyFileName = @"filename";
OCTUSMetadataKey OCTUSMetadataKeyChecksum = @"checksum";
OCTUSMetadataKey OCTUSMetadataKeyMTime = @"mtime";
