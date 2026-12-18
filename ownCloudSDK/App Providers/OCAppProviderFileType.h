//
//  OCAppProviderFileType.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 05.09.22.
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
#import "OCTypes.h"
#import "OCResourceRequest.h"

@class OCAppProvider;
@class OCAppProviderApp;

typedef NSString* OCAppProviderAppName;

NS_ASSUME_NONNULL_BEGIN

@interface OCAppProviderFileType : NSObject

@property(weak,nullable) OCAppProvider *provider;

@property(strong,nullable) OCMIMEType mimeType;
@property(strong,nullable) OCFileExtension extension;

@property(strong,nullable) NSString *name;
@property(strong,nullable) NSURL *iconURL;
@property(strong,nullable) NSString *typeDescription;

@property(strong,nullable,nonatomic,readonly) OCResourceRequest *iconResourceRequest;
@property(strong,nullable,nonatomic,readonly) UIImage *icon;

@property(assign) BOOL allowCreation;
@property(strong,nullable) OCAppProviderAppName defaultAppName;
@property(weak,nullable) OCAppProviderApp *defaultApp;

@end

NS_ASSUME_NONNULL_END
