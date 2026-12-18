//
//  OCItemVersionIdentifier.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 26.04.18.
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

#import <Foundation/Foundation.h>
#import "OCTypes.h"

@interface OCItemVersionIdentifier : NSObject <NSSecureCoding, NSCopying>

@property(strong,readonly) OCFileID fileID; //!< Unique identifier of the item on the server (persists over lifetime of file, incl. across modifications) (files only)
@property(strong,readonly) OCFileETag eTag; //!< ETag of the item on the server (changes with every modification)

- (instancetype)initWithFileID:(OCFileID)fileID eTag:(OCFileETag)eTag;

@end
