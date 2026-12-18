//
//  GAGraphData+Decoder.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 26.01.22.
//  Copyright © 2022 ownCloud GmbH. All rights reserved.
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

// Class property and JSON property names are identical
#define GA_SET(prpName, clName, collectionCl) instance.prpName = [structure objectForKey:@#prpName ofClass:clName.class inCollection:collectionCl required:NO context:context error:outError]
#define GA_SET_REQ(prpName, clName, collectionCl) instance.prpName = [structure objectForKey:@#prpName ofClass:clName.class inCollection:collectionCl required:YES context:context error:outError]

// Class property and JSON property names differ
#define GA_MAP(prpName, jsonName, clName, collectionCl) instance.prpName = [structure objectForKey:@jsonName ofClass:clName.class inCollection:collectionCl required:NO context:context error:outError]
#define GA_MAP_REQ(prpName, jsonName, clName, collectionCl) instance.prpName = [structure objectForKey:@jsonName ofClass:clName.class inCollection:collectionCl required:YES context:context error:outError]

NS_ASSUME_NONNULL_BEGIN

@class GAGraphContext;

@interface NSDictionary (GAGraphDataDecoder)

- (nullable id)objectForKey:(NSString *)key ofClass:(Class)class inCollection:(nullable Class)collectionClass required:(BOOL)required context:(nullable GAGraphContext *)context error:(NSError * _Nullable * _Nullable)outError;

+ (nullable id)object:(id)inObject key:(nullable NSString *)key ofClass:(Class)class inCollection:(nullable Class)collectionClass required:(BOOL)required context:(nullable GAGraphContext *)context error:(NSError * _Nullable * _Nullable)outError;

@end

NS_ASSUME_NONNULL_END
