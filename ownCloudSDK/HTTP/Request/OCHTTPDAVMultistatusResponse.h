//
//  OCHTTPDAVMultistatusResponse.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 13.11.18.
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

#import <Foundation/Foundation.h>
#import "OCXMLParser.h"
#import "OCHTTPStatus.h"
#import "OCTypes.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCHTTPDAVMultistatusResponse : NSObject <OCXMLObjectCreation>

				  	// status code	   	// propName    // string value or NSNull.null
@property(strong,readonly) NSDictionary <OCHTTPStatus *, NSDictionary <NSString *, id> *> *valueForPropByStatusCode;
@property(strong,readonly) OCPath path;

- (nullable OCHTTPStatus *)statusForProperty:(NSString *)propertyName;

@end

NS_ASSUME_NONNULL_END
