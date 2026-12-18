//
//  OCBookmark+ServerInstance.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 07.03.23.
//  Copyright © 2023 ownCloud GmbH. All rights reserved.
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
#import "OCBookmark.h"

@class OCBookmark;
@class OCServerInstance;

NS_ASSUME_NONNULL_BEGIN

@interface OCBookmark (ServerInstance)

- (void)applyServerInstance:(OCServerInstance *)serverInstance; //!< Applies the server instance on the bookmark, so that the bookmark can be used to connect to the server instance

@end

NS_ASSUME_NONNULL_END
