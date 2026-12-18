//
//  NSString+TUSMetadata.h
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

#import <Foundation/Foundation.h>

typedef NSString* OCTUSMetadataKey;
typedef NSString* OCTUSMetadataString;
typedef NSDictionary<OCTUSMetadataKey,NSString*>* OCTUSMetadata;
typedef NSMutableDictionary<OCTUSMetadataKey,NSString*>* OCTUSMutableMetadata;

NS_ASSUME_NONNULL_BEGIN

@interface NSString (TUSMetadata)

+ (nullable OCTUSMetadataString)stringFromTUSMetadata:(nullable OCTUSMetadata)metadata; //!< Creates an "Upload-Metadata"-styled string from an NSDictionary

@property(nullable,strong,readonly) OCTUSMetadata tusMetadata; //!< Returns an NSDictionary from an "Upload-Metadata"-styled string

@end

extern NSString *OCTUSMetadataNilValue; //!< Value for keys that should be encoded solely as keys, but without value

extern OCTUSMetadataKey OCTUSMetadataKeyFileName;
extern OCTUSMetadataKey OCTUSMetadataKeyChecksum;
extern OCTUSMetadataKey OCTUSMetadataKeyMTime;

NS_ASSUME_NONNULL_END
