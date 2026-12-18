//
//  GAGraphObject.h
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
#import "GAGraph.h"
#import "GAGraphStruct+Encoder.h"
#import "GAGraphData+Decoder.h"

NS_ASSUME_NONNULL_BEGIN

@class GAGraphContext;

typedef NSMutableDictionary<NSString*,id>* GAGraphStruct; //!< A graph struct is a dictionary that can be encoded as JSON to send to the server

@protocol GAGraphObject <NSObject>

@required
+ (nullable instancetype)decodeGraphData:(GAGraphData)structure context:(nullable GAGraphContext *)context error:(NSError * _Nullable * _Nullable)outError;
- (nullable GAGraphStruct)encodeToGraphStructWithContext:(nullable GAGraphContext *)context error:(NSError * _Nullable * _Nullable)outError;

@optional
@property(readonly,strong,nonatomic) GAGraphType graphType;
@property(readonly,strong,nonatomic) GAGraphIdentifier graphIdentifier;

@end

#define GANull ((id)NSNull.null)

NS_ASSUME_NONNULL_END
