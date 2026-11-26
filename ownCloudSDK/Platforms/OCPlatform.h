//
//  OCPlatform.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 17.01.22.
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

#pragma mark - iOS, iPadOS, watchOS, tvOS

#if TARGET_OS_IPHONE
#import <UIKit/UIKit.h>

#define OCView UIView
#endif /* TARGET_OS_IPHONE */

#pragma mark - macOS

#if TARGET_OS_OSX
#import <AppKit/AppKit.h>

#define OCView NSView
#endif /* TARGET_OS_OSX */

typedef NS_ENUM(NSUInteger, OCPlatformMemoryConfiguration)
{
	OCPlatformMemoryConfigurationDefault,	//!< Default memory configuration
	OCPlatformMemoryConfigurationMinimum	//!< Try using only the minimum amount of memory needed
} __attribute__((enum_extensibility(closed)));

NS_ASSUME_NONNULL_BEGIN

@interface OCPlatform : NSObject

@property(readonly,strong,nonatomic,class) OCPlatform *current;

@property(assign) OCPlatformMemoryConfiguration memoryConfiguration;

@end

NS_ASSUME_NONNULL_END
