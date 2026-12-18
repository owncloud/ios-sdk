//
//  OCDataConverter.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 08.03.22.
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
#import "OCDataTypes.h"

@class OCDataRenderer;
@class OCDataConverter;

NS_ASSUME_NONNULL_BEGIN

typedef id _Nullable(^OCDataConversion)(OCDataConverter *converter, id _Nullable input, OCDataRenderer * _Nullable renderer, NSError * _Nullable * _Nullable outError, OCDataViewOptions _Nullable options);

@interface OCDataConverter : NSObject
{
	OCDataConversion _conversion;
}

@property(readonly,nonatomic) OCDataItemType inputType; //!< type this converter converts from
@property(readonly,nonatomic) OCDataItemType outputType; //!< type this converter converts to

- (instancetype)initWithInputType:(OCDataItemType)inputType outputType:(OCDataItemType)outputType conversion:(OCDataConversion)conversion; //!< Create a new converter using a conversion-block.

- (nullable id)convert:(nullable id)input renderer:(nullable OCDataRenderer *)renderer error:(NSError * _Nullable * _Nullable)outError withOptions:(nullable OCDataViewOptions)options; //!< Converts the input object (of .inputType) to an object of .outputType.

@end

NS_ASSUME_NONNULL_END
