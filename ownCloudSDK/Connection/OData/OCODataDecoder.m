//
//  OCODataDecoder.m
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

#import "OCODataDecoder.h"
#import "OCConnection+OData.h"
#import "GAODataError.h"
#import "NSError+OCError.h"
#import "OCODataResponse.h"
#import "OCMacros.h"

@implementation OCODataDecoder

- (instancetype)initWithLibreGraphID:(OCODataLibreGraphID)libreGraphID entityClass:(nullable Class)entityClass customDecoder:(nullable OCODataCustomDecoder)customDecoder
{
	if ((self = [super init]) != nil)
	{
		_libreGraphID = libreGraphID;
		_entityClass = entityClass;
		_customDecoder = [customDecoder copy];
	}

	return (self);
}

- (nullable id)decodeValue:(id)value error:(NSError * _Nullable * _Nullable)outError
{
	if (_customDecoder == nil)
	{
		OCODataResponse *decodedResponse = [OCODataDecoder decodeODataResponse:value entityClass:_entityClass options:nil];

		if (outError != NULL)
		{
			*outError = decodedResponse.error;
		}

		return (decodedResponse.result);
	}

	return self.customDecoder(value, outError);
}

+ (nullable OCODataResponse *)decodeODataResponse:(id)jsonObj entityClass:(nullable Class)entityClass options:(nullable OCODataOptions)options
{
	NSMutableDictionary<OCODataLibreGraphID, id> *libreGraphObjects = nil;
	NSError *returnError = nil;
	id returnResult = nil;
	NSDictionary<NSString *, id> *jsonDictionary = OCTypedCast(jsonObj, NSDictionary);
	NSArray *jsonArray = OCTypedCast(jsonObj, NSArray);
	NSString *valueKey = options[OCODataOptionKeyValueKey];

	if (valueKey == nil) { valueKey = @"value"; }

	if (jsonDictionary != nil)
	{
		if (jsonDictionary[@"error"] != nil)
		{
			NSError *decodeError = nil;

			GAODataError *dataError = [NSDictionary object:jsonDictionary key:nil ofClass:GAODataError.class inCollection:Nil required:NO context:nil error:&decodeError];
			returnError = dataError.nativeError;
		}
		else if ((jsonDictionary[valueKey] != nil) && (entityClass != nil))
		{
			if ([jsonDictionary[valueKey] isKindOfClass:NSArray.class])
			{
				returnResult = [jsonDictionary objectForKey:valueKey ofClass:entityClass inCollection:NSArray.class required:NO context:nil error:&returnError];
			}
			else
			{
				returnResult = [jsonDictionary objectForKey:valueKey ofClass:entityClass inCollection:Nil required:NO context:nil error:&returnError];
			}
		}
		else if (entityClass != nil)
		{
		 	// If OCODataOptionKeyValueKey is set, do NOT fall back to jsonDictionary root in attempt to decode to the entity class ..
			if (options[OCODataOptionKeyValueKey] != nil)
			{
				returnResult = nil; // .. but return a nil value instead.
			}
			else
			{
				returnResult = [NSDictionary object:jsonDictionary key:nil ofClass:entityClass inCollection:Nil required:YES context:nil error:&returnError];
			}
		}
		else
		{
			returnError = OCError(OCErrorResponseUnknownFormat);
		}

		if (returnError == nil)
		{
			NSArray<OCODataDecoder *> *decoders;
			if ((decoders = OCTypedCast(options[OCODataOptionKeyLibreGraphDecoders], NSArray)) != nil)
			{
				libreGraphObjects = [NSMutableDictionary new];

				for (OCODataDecoder *decoder in decoders)
				{
					if (jsonDictionary[decoder.libreGraphID] != nil)
					{
						NSError *decodeError = nil;

						id value = [decoder decodeValue:jsonDictionary[decoder.libreGraphID] error:&decodeError];

						if (decodeError != nil) {
							returnError = decodeError;
							break;
						}

						if (value != nil) {
							[libreGraphObjects setObject:value forKey:decoder.libreGraphID];
						}
					}
				}
			}
		}
	}
	else if (jsonArray != nil)
	{
		NSMutableArray *decodedObjects = [NSMutableArray new];
		for (id jsonObj in jsonArray)
		{
			id decodedObj = [NSDictionary object:jsonObj key:nil ofClass:entityClass inCollection:Nil required:YES context:nil error:&returnError];
			if (returnError != nil) { break; }
			if (decodedObj != nil) {
				[decodedObjects addObject:decodedObj];
			}
		}
		returnResult = decodedObjects;
	}
	else
	{
		returnError = OCError(OCErrorInvalidParameter);
	}

	OCLogDebug(@"OData response: returnResult=%@, error=%@, json: %@", returnResult, returnError, jsonDictionary);

	return ([[OCODataResponse alloc] initWithError:returnError result:returnResult libreGraphObjects:libreGraphObjects]);
}

@end

OCODataOptionKey OCODataOptionKeyLibreGraphDecoders = @"libreGraphDecoders";
