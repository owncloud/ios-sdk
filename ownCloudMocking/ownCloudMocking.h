//
//  ownCloudMocking.h
//  ownCloudMocking
//
//  Created by Felix Schwarz on 11.07.18.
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

#import <UIKit/UIKit.h>

//! Project version number for ownCloudMocking.
FOUNDATION_EXPORT double ownCloudMockingVersionNumber;

//! Project version string for ownCloudMocking.
FOUNDATION_EXPORT const unsigned char ownCloudMockingVersionString[];

// In this header, you should import all the public headers of your framework using statements like #import <ownCloudMocking/PublicHeader.h>

#import <ownCloudMocking/OCMockManager.h>
#import <ownCloudMocking/NSObject+OCMockManager.h>

#import <ownCloudMocking/OCAuthenticationMethod+OCMocking.h>
#import <ownCloudMocking/OCAuthenticationMethodBasicAuth+OCMocking.h>
#import <ownCloudMocking/OCAuthenticationMethodOAuth2+OCMocking.h>
#import <ownCloudMocking/OCConnection+OCMocking.h>
#import <ownCloudMocking/OCCoreManager+OCMocking.h>
#import <ownCloudMocking/OCQuery+OCMocking.h>
