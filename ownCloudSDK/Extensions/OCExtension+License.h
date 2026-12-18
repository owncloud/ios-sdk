//
//  OCExtension+License.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 23.08.18.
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

#import "OCExtension.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCExtension (License)

+ (instancetype)licenseExtensionWithIdentifier:(NSString *)identifier bundleOfClass:(Class)class title:(NSString *)title resourceName:(NSString *)resourceName fileExtension:(nullable NSString *)fileExtension;
+ (instancetype)licenseExtensionWithIdentifier:(NSString *)identifier bundle:(NSBundle *)bundle title:(NSString *)title resourceName:(NSString *)resourceName fileExtension:(nullable NSString *)fileExtension;

@end

/**
	Extension type to expose a license's text.

	Provided object: dictionary with the following keys:
		- "title" [NSString]: title to use before the license text
		- "url" [NSURL]: URL of the license text. The suffix should indicate file type. Unknown suffixes are handled as plain text.
*/
extern OCExtensionType OCExtensionTypeLicense;

NS_ASSUME_NONNULL_END

#import "OCExtensionManager.h"
