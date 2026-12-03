//
//  OCODataDecoder.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 16.12.24.
//  Copyright © 2024 ownCloud GmbH. All rights reserved.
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
#import "OCODataTypes.h"
#import "OCODataResponse.h"

NS_ASSUME_NONNULL_BEGIN

@class OCHTTPResponse;

typedef _Nonnull id(^OCODataCustomDecoder)(id value, NSError * _Nullable * _Nullable outError);

@interface OCODataDecoder : NSObject

@property(strong,readonly) OCODataLibreGraphID libreGraphID; //!< Libre graph ID to decode, f.ex. "@libre.graph.permissions.roles.allowedValues"
@property(strong,readonly,nullable) Class entityClass; //!< Class to decode objects to
@property(copy,readonly,nullable) OCODataCustomDecoder customDecoder; //!< Decodes the value for libreGraphID and returns the translation as a result

+ (nullable OCODataResponse *)decodeODataResponse:(NSDictionary<NSString *, id> *)jsonDictionary entityClass:(nullable Class)entityClass options:(nullable OCODataOptions)options;

- (instancetype)initWithLibreGraphID:(OCODataLibreGraphID)libreGraphID entityClass:(nullable Class)entityClass customDecoder:(nullable OCODataCustomDecoder)customDecoder;
- (nullable id)decodeValue:(id)value error:(NSError * _Nullable * _Nullable)outError;

@end

extern OCODataOptionKey OCODataOptionKeyLibreGraphDecoders; //!< Array of OCODataDecoder to decode additional Libre Graph elements

NS_ASSUME_NONNULL_END
