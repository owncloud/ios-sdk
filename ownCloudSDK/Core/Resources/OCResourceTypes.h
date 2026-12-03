//
//  OCResourceTypes.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.02.21.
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

#import <Foundation/Foundation.h>

typedef NSString* OCResourceSourceIdentifier NS_TYPED_ENUM;

typedef NS_ENUM(NSInteger, OCResourceQuality)
{
	OCResourceQualityNone = 0,	//!< Resource can't be provided

	// Dynamically generated, may be cached
	OCResourceQualityFallback = 25,	//!< Fallback content, i.e. generated placeholder thumbnails

	// Stored permanently
	OCResourceQualityNormal = 50,	//!< Normal quality, i.e. thumbnails from the server
	OCResourceQualityHigh = 75,	//!< High quality, i.e. a local thumbnail generator for videos, PDFs, office formats

	// Ordering logic only
	OCResourceQualityCached = 100,	//!< Intermediate quality returned by the cache to ensure the cache response is awaited before any other source is asked to retrieve the resource. Returned resource's quality will differ and represent the actual quality that was stored in the cache.

	// Logically maximum quality
	OCResourceQualityMaximum = OCResourceQualityCached
};

typedef NSString* OCResourceType NS_TYPED_ENUM; //!< Type of resource, f.ex. thumbnail or avatar
typedef NSString* OCResourceIdentifier; //!< An identifier that identifies the resource, f.ex. the file ID or user name
typedef NSString* OCResourceVersion; //!< A string that can be used to distinguish versions (through equality comparison - *this is the version that counts to detect changes*), f.ex. checksums, timeframe-specific values to limit request frequency or even ETags
typedef NSString* OCResourceRemoteVersion; //!< A string provided by a remote location indicating its version of the resource, f.ex. ETags, purely for use cases to improve request-efficiency (f.ex. via If-Match headers)
typedef NSString* OCResourceStructureDescription; //!< A string describing the structure properties of the resource that can affect resource generation or return, such as f.ex. the MIME type (which can change after a rename, without causing ID or version to change)
typedef NSString* OCResourceMetadata; //!< A resource-specific string with metadata on the resource's data

typedef NSString* OCResourceMIMEType;
