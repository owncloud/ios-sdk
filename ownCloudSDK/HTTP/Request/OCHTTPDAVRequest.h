//
//  OCHTTPDAVRequest.h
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

#import "OCHTTPRequest.h"
#import "OCXMLNode.h"
#import "OCHTTPDAVMultistatusResponse.h"
#import "OCTypes.h"
#import "OCItem.h"
#import "OCUser.h"
#import "OCDrive.h"

typedef NS_ENUM(NSInteger, OCPropfindDepth) {
	OCPropfindDepthInfinity = -1,
	OCPropfindDepthItemOnly = 0,
	OCPropfindDepthItemAndImmediateChildren
};

@interface OCHTTPDAVRequest : OCHTTPRequest <NSXMLParserDelegate>
{
	// Parsing variables
	OCItem *_parseItem;
	NSMutableArray <OCItem *> *_parseResultItems;
	NSError *_parseError;
	
	NSMutableArray <NSString *> *_parseTagPath;
	NSMutableDictionary <OCPath, OCHTTPDAVMultistatusResponse *> *_parsedResponsesByPath;

	NSString *_parseCurrentElement;
}

@property(strong) OCXMLNode *xmlRequest;

+ (instancetype)propfindRequestWithURL:(NSURL *)url depth:(OCPropfindDepth)depth;
+ (instancetype)proppatchRequestWithURL:(NSURL *)url content:(NSArray <OCXMLNode *> *)contentNodes;
+ (instancetype)reportRequestWithURL:(NSURL *)url rootElementName:(NSString *)rootElementName content:(NSArray <OCXMLNode *> *)contentNodes;

- (OCXMLNode *)xmlRequestPropAttribute;

- (NSArray <OCItem *> *)responseItemsForBasePath:(NSString *)basePath drives:(NSArray<OCDrive *> *)drives reuseUsersByID:(NSMutableDictionary<NSString *,OCUser *> *)usersByUserID driveID:(OCDriveID)driveID withErrors:(NSArray <NSError *> **)errors;
- (NSDictionary <OCPath, OCHTTPDAVMultistatusResponse *> *)multistatusResponsesForBasePath:(NSString *)basePath;

@end
