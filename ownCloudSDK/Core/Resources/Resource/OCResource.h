//
//  OCResource.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 30.09.20.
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

#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>

#import "OCResourceTypes.h"

NS_ASSUME_NONNULL_BEGIN

@class OCResourceRequest;

@interface OCResource : NSObject <NSSecureCoding>

@property(strong) OCResourceType type;
@property(strong) OCResourceIdentifier identifier;
@property(strong,nullable) OCResourceVersion version;
@property(strong,nullable) OCResourceRemoteVersion remoteVersion;
@property(strong,nullable) OCResourceStructureDescription structureDescription;

@property(strong,nullable) OCResourceSourceIdentifier originSourceIdentifier; //!< Identifier of the source the resource originated from (optional, NOT serialized)

@property(assign) OCResourceQuality quality;

@property(strong,nullable) OCResourceMetadata metaData;
@property(strong,nullable) OCResourceMIMEType mimeType;

@property(strong,nullable) NSURL *url; //!< URL at which the resource is stored (optional)
@property(strong,nullable,nonatomic) NSData *data; //!< Data of the resource. If data == nil and url != nil, loads contents of url.

@property(strong,nullable) NSDate *timestamp;

- (instancetype)initWithRequest:(OCResourceRequest *)request;

@end

extern OCResourceType OCResourceTypeAny;
extern OCResourceType OCResourceTypeAvatar;
extern OCResourceType OCResourceTypeItemThumbnail;
extern OCResourceType OCResourceTypeDriveItem;
extern OCResourceType OCResourceTypeURLItem;

NS_ASSUME_NONNULL_END
