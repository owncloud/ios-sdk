//
//  OCAppProviderApp.h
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
#import "OCAppProviderFileType.h"
#import "OCItem.h"
#import "OCResourceRequest.h"

@class OCAppProvider;

typedef NSString* OCAppProviderViewMode NS_TYPED_ENUM;

NS_ASSUME_NONNULL_BEGIN

@interface OCAppProviderApp : NSObject

@property(weak,nullable) OCAppProvider *provider;

@property(strong,nullable) OCAppProviderAppName name;
@property(strong,nullable) NSURL *iconURL;

@property(strong,nullable,nonatomic,readonly) OCResourceRequest *iconResourceRequest;
@property(strong,nullable,nonatomic,readonly) UIImage *icon;

@property(strong,nullable) NSArray<OCAppProviderFileType *> *supportedTypes;

- (void)addSupportedType:(OCAppProviderFileType *)type;

- (BOOL)supportsItem:(OCItem *)item;

@end

extern OCAppProviderViewMode OCAppProviderViewModeView;  //!< user can view in the opening app (download is not possible)
extern OCAppProviderViewMode OCAppProviderViewModeRead;  //!< user can view and download from the opening app
extern OCAppProviderViewMode OCAppProviderViewModeWrite; //!< user can edit and download in the opening app

NS_ASSUME_NONNULL_END
