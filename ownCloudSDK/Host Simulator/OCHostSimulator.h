//
//  OCHostSimulator.h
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
#import "OCConnection.h"
#import "OCHostSimulatorResponse.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^OCHostSimulatorResponseHandler)(NSError * _Nullable error, OCHostSimulatorResponse * _Nullable response);
typedef BOOL(^OCHostSimulatorRequestHandler)(OCConnection *connection, OCHTTPRequest *request, OCHostSimulatorResponseHandler responseHandler);

@interface OCHostSimulator : NSObject <OCConnectionHostSimulator>

@property(nullable,strong) OCCertificate *certificate;
@property(nullable,strong) NSString *hostname;

@property(nullable,strong) NSDictionary <NSString *, OCHostSimulatorResponse *> *responseByPath;

@property(nullable,copy) OCHostSimulatorRequestHandler requestHandler;
@property(nullable,copy) OCHostSimulatorRequestHandler unroutableRequestHandler;

@end

NS_ASSUME_NONNULL_END
