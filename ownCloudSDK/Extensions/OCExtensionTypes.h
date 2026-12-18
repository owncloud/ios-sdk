//
//  OCExtensionTypes.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.08.18.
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

#ifndef OCExtensionTypes_h
#define OCExtensionTypes_h

typedef NSString* OCExtensionType NS_TYPED_EXTENSIBLE_ENUM; //!< The type of extension.
typedef NSString* OCExtensionLocationIdentifier NS_TYPED_EXTENSIBLE_ENUM; //!< Identifier uniquely identifying a particular location in the app / SDK.

typedef NSString* OCExtensionIdentifier NS_TYPED_EXTENSIBLE_ENUM; //!< Identifier uniquely identifying the extension.

typedef NSString* OCExtensionMetadataKey NS_TYPED_EXTENSIBLE_ENUM;
typedef NSDictionary<OCExtensionMetadataKey,id>* OCExtensionMetadata;

typedef NS_ENUM(NSUInteger,OCExtensionPriority)	 //!< Priority of the extension in comparison to others. Larger values rank higher.
{
	OCExtensionPriorityNoMatch = 0,	//!< Extension doesn't match

	OCExtensionPriorityTypeMatch = 100, //!< Extension type does match
	OCExtensionPriorityLocationMatch = 1000, //!< Extension type and location do match
	OCExtensionPriorityRequirementMatch = 2000, //!< Extension type, location and requirements do match

	OCExtensionPriorityFeatureMatchPlus = 10, //!< Value added to the match score for every preference that is met
};

typedef NSDictionary<NSString*,id>* OCExtensionRequirements; //!< A dictionary of requirements.

#endif /* OCExtensionTypes_h */
