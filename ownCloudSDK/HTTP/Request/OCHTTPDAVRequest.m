//
//  OCConnectionDAVRequest.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 05.03.18.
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

#import "OCHTTPDAVRequest.h"
#import "OCItem.h"
#import "OCXMLParser.h"
#import "OCLogger.h"
#import "OCHTTPDAVMultistatusResponse.h"

@implementation OCHTTPDAVRequest

+ (instancetype)propfindRequestWithURL:(NSURL *)url depth:(OCPropfindDepth)depth
{
	OCHTTPDAVRequest *request = [OCHTTPDAVRequest requestWithURL:url];
	
	request.method = OCHTTPMethodPROPFIND;
	request.xmlRequest = [OCXMLNode documentWithRootElement:
		[OCXMLNode elementWithName:@"D:propfind" attributes:@[
			[OCXMLNode namespaceWithName:@"D" stringValue:@"DAV:"],
			[OCXMLNode namespaceWithName:@"oc" stringValue:@"http://owncloud.org/ns"]
		] children:@[
			[OCXMLNode elementWithName:@"D:prop"]
		]]
	];
	[request setValue:@"application/xml" forHeaderField:OCHTTPHeaderFieldNameContentType];
	[request setValue:@"return=minimal" forHeaderField:OCHTTPHeaderFieldNamePrefer]; // Reduce the HTTP body size by omitting the 404 parts (https://datatracker.ietf.org/doc/html/rfc8144#section-2.1, https://github.com/cs3org/reva/pull/3222)
	[request setValue:((depth == OCPropfindDepthInfinity) ? @"infinity" : [NSString stringWithFormat:@"%lu", (unsigned long)depth]) forHeaderField:OCHTTPHeaderFieldNameDepth];

	return (request);
}

+ (instancetype)proppatchRequestWithURL:(NSURL *)url content:(NSArray <OCXMLNode *> *)contentNodes
{
	OCHTTPDAVRequest *request = [OCHTTPDAVRequest requestWithURL:url];

	request.method = OCHTTPMethodPROPPATCH;
	request.xmlRequest = [OCXMLNode documentWithRootElement:
		[OCXMLNode elementWithName:@"D:propertyupdate" attributes:@[
			[OCXMLNode namespaceWithName:@"D" stringValue:@"DAV:"],
			[OCXMLNode namespaceWithName:@"oc" stringValue:@"http://owncloud.org/ns"]
		] children:contentNodes]
	];
	[request setValue:@"application/xml" forHeaderField:OCHTTPHeaderFieldNameContentType];

	return (request);
}

+ (instancetype)reportRequestWithURL:(NSURL *)url rootElementName:(NSString *)rootElementName content:(NSArray <OCXMLNode *> *)contentNodes
{
	OCHTTPDAVRequest *request = [OCHTTPDAVRequest requestWithURL:url];

	request.method = OCHTTPMethodREPORT;
	request.xmlRequest = [OCXMLNode documentWithRootElement:
		[OCXMLNode elementWithName:rootElementName attributes:@[
			[OCXMLNode namespaceWithName:@"D" stringValue:@"DAV:"],
			[OCXMLNode namespaceWithName:@"oc" stringValue:@"http://owncloud.org/ns"]
		] children:contentNodes]
	];
	[request setValue:@"application/xml" forHeaderField:OCHTTPHeaderFieldNameContentType];

	return (request);
}

- (OCXMLNode *)xmlRequestPropAttribute
{
	return ([[_xmlRequest nodesForXPath:@"D:propfind/D:prop"] firstObject]);
}

- (NSData *)bodyData
{
	if ((_bodyData == nil) && (_xmlRequest != nil))
	{
		_bodyData = [_xmlRequest XMLUTF8Data];
	}
	
	return (_bodyData);
}

- (NSArray <OCItem *> *)responseItemsForBasePath:(NSString *)basePath drives:(NSArray<OCDrive *> *)drives reuseUsersByID:(NSMutableDictionary<NSString *,OCUser *> *)usersByUserID driveID:(nullable OCDriveID)driveID withErrors:(NSArray <NSError *> **)errors
{
	NSArray <OCItem *> *responseItems = nil;
	NSData *responseData = self.httpResponse.bodyData;

	if (responseData != nil)
	{
		@synchronized(self)
		{
			responseItems = _parseResultItems;
		}

		if (responseItems == nil)
		{
			OCXMLParser *parser;

			if ((parser = [[OCXMLParser alloc] initWithData:responseData]) != nil)
			{
				if (basePath != nil)
				{
					NSMutableDictionary<NSString *,id> *options = [NSMutableDictionary new];
					NSMutableDictionary<NSString *, OCDriveID> *drivePrefixMap = nil;

					if (drives != nil)
					{
						drivePrefixMap = [NSMutableDictionary new];
						for (OCDrive *drive in drives)
						{
							if (drive.specialType != nil)
							{
								NSString *drivePrefixPath = [[NSString alloc] initWithFormat:@"/%@/", drive.identifier];
								drivePrefixMap[drivePrefixPath] = drive.identifier;
							}
						}
					}

					options[@"basePath"] = basePath;
					options[@"usersByUserID"] = usersByUserID;
					options[@"drivePrefixMap"] = drivePrefixMap;

					parser.options = options;
				}

				[parser addObjectCreationClasses:@[ [OCItem class], [NSError class] ]];

				if ([parser parse])
				{
					// OCLogDebug(@"Parsed objects: %@", parser.parsedObjects);

					@synchronized(self)
					{
						responseItems = _parseResultItems = parser.parsedObjects;

						if (driveID != nil)
						{
							for (OCItem *item in responseItems)
							{
								item.driveID = driveID;
							}
						}
					}
				}

				if (parser.errors.count > 0)
				{
					OCLogDebug(@"DAV Error(s): %@", parser.errors);
					if (errors != NULL)
					{
						*errors = parser.errors;
					}
				}
			}
		}
	}

	return (responseItems);
}

- (NSDictionary <OCPath, OCHTTPDAVMultistatusResponse *> *)multistatusResponsesForBasePath:(NSString *)basePath
{
	NSMutableDictionary <OCPath, OCHTTPDAVMultistatusResponse *> *responsesByPath = nil;
	NSData *responseData = self.httpResponse.bodyData;

	if (responseData != nil)
	{
		@synchronized(self)
		{
			responsesByPath = _parsedResponsesByPath;
		}

		if (responsesByPath == nil)
		{
			OCXMLParser *parser;

			if ((parser = [[OCXMLParser alloc] initWithData:responseData]) != nil)
			{
				if (basePath != nil)
				{
					parser.options = [NSMutableDictionary dictionaryWithObjectsAndKeys:
						basePath, @"basePath",
					nil];
				}

				[parser addObjectCreationClasses:@[ [OCHTTPDAVMultistatusResponse class] ]];

				if ([parser parse])
				{
					// OCLogDebug(@"Parsed objects: %@", parser.parsedObjects);

					@synchronized(self)
					{
						responsesByPath = [NSMutableDictionary new];

						for (id parsedObject in parser.parsedObjects)
						{
							if ([parsedObject isKindOfClass:[OCHTTPDAVMultistatusResponse class]])
							{
								OCHTTPDAVMultistatusResponse *multiStatusResponse = (OCHTTPDAVMultistatusResponse *)parsedObject;

								if (multiStatusResponse.path != nil)
								{
									responsesByPath[multiStatusResponse.path] = multiStatusResponse;
								}
							}
						}

						_parsedResponsesByPath = responsesByPath;
					}
				}
			}
		}
	}

	return (responsesByPath);
}

@end
