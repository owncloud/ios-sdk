//
//  OCHTTPResponse+DAVError.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 08.03.19.
//  Copyright © 2019 ownCloud GmbH. All rights reserved.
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

#import "OCHTTPResponse+DAVError.h"
#import "OCXMLParser.h"
#import "OCXMLParserNode.h"

@implementation OCHTTPResponse (DAVError)

- (nullable NSError *)bodyParsedAsDAVError
{
	NSString *contentType = nil;
	NSError *error = nil;

	if ((contentType = self.contentType) != nil)
	{
		if ([contentType hasPrefix:@"application/xml"])
		{
			OCXMLParser *parser = nil;

			if ((parser = [[OCXMLParser alloc] initWithData:self.bodyData]) != nil)
			{
				[parser addObjectCreationClasses:@[ [NSError class] ]];

				if ([parser parse])
				{
					for (NSError *parsedError in parser.errors)
					{
						if ([parsedError.domain isEqual:OCDAVErrorDomain])
						{
							error = parsedError;
							break;
						}
					}
				}
			}
		}
	}

	return (error);
}

@end
