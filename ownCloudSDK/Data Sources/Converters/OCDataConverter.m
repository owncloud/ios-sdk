//
//  OCDataConverter.m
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

#import "OCDataConverter.h"
#import "NSError+OCError.h"

@implementation OCDataConverter

- (instancetype)initWithInputType:(OCDataItemType)inputType outputType:(OCDataItemType)outputType conversion:(OCDataConversion)conversion
{
	if ((self = [super init]) != nil)
	{
		_inputType = inputType;
		_outputType = outputType;
		_conversion = [conversion copy];
	}

	return (self);
}

- (id)convert:(id)input renderer:(OCDataRenderer *)renderer error:(NSError * _Nullable __autoreleasing *)outError withOptions:(OCDataViewOptions)options
{
	if (_conversion == nil)
	{
		if (outError != NULL)
		{
			*outError = OCError(OCErrorFeatureNotImplemented);
		}

		return (nil);
	}

	return (_conversion(self, input, renderer, outError, options));
}

@end
