//
//  OCHostSimulatorResponse.h
//  ownCloudSDKTests
//
//  Created by Felix Schwarz on 20.03.18.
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
#import "OCHTTPStatus.h"

@interface OCHostSimulatorResponse : NSObject

@property(strong) NSURL *url; //!< URL of the response. If nil, the OCHostSimulator will set this property prior to calling .response.

@property(assign) OCHTTPStatusCode statusCode; //!< HTTP Status Code of the response
@property(strong) NSDictionary<NSString *,NSString *> *httpHeaders; //!< HTTP headers of the response

@property(strong,nonatomic) NSHTTPURLResponse *response; //!< Can either be set directly - or is built for you from .statusCode and .httpHeaders

@property(strong,nonatomic) NSData *bodyData; //!< Data making up the body of the HTTP response
@property(strong,nonatomic) NSURL *bodyURL; //!< URL to the file containing the data making up the body of the HTTP response

+ (instancetype)responseWithURL:(NSURL *)url statusCode:(OCHTTPStatusCode)statusCode headers:(NSDictionary<NSString *,NSString *> *)headers contentType:(NSString *)contentType bodyData:(NSData *)bodyData;
+ (instancetype)responseWithURL:(NSURL *)url statusCode:(OCHTTPStatusCode)statusCode headers:(NSDictionary<NSString *,NSString *> *)headers contentType:(NSString *)contentType body:(NSString *)bodyString;

@end
