//
//  OCDataConverterPipeline.m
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

#import "OCDataConverterPipeline.h"

@implementation OCDataConverterPipeline

- (instancetype)initWithConverters:(NSArray<OCDataConverter *> *)converters
{
	if ((self = [super init]) != nil)
	{
		_converters = converters;
	}

	return (self);
}

- (OCDataItemType)inputType
{
	return (_converters.firstObject.inputType);
}

- (OCDataItemType)outputType
{
	return (_converters.lastObject.outputType);
}

- (id)convert:(id)originalInput renderer:(OCDataRenderer *)renderer error:(NSError * _Nullable __autoreleasing *)outError withOptions:(OCDataViewOptions)options
{
	id output = nil;
	id input = originalInput;

	for (OCDataConverter *converter in _converters)
	{
		NSError *converterError = nil;

		output = [converter convert:input renderer:renderer error:&converterError withOptions:options];

		// If a converter returns an error, no further conversion takes place - we return nil and the error directly
		if (converterError != nil)
		{
			if (outError != NULL)
			{
				*outError = converterError;
			}

			return (nil);
		}

		// If a converter returns nil, no further conversion takes place - we return nil directly
		if (output == nil)
		{
			return (nil);
		}

		input = output;
	}

	return (output);
}

@end
