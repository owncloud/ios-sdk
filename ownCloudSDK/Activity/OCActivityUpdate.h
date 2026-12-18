//
//  OCActivityUpdate.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.01.19.
//  Copyright © 2019 ownCloud GmbH. All rights reserved.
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
#import "OCActivity.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger,OCActivityUpdateType)
{
	OCActivityUpdateTypePublish,
	OCActivityUpdateTypeProperty,
	OCActivityUpdateTypeUnpublish
} __attribute__((enum_extensibility(closed)));

@interface OCActivityUpdate : NSObject
{
	OCActivityUpdateType _type;
	OCActivityIdentifier _identifier;
	NSMutableDictionary <NSString *, id<NSObject>> *_updatesByKeyPath;
}

@property(readonly) OCActivityUpdateType type; //!< The type of activity

@property(readonly,strong) OCActivityIdentifier identifier;

@property(readonly,strong) OCActivity *activity;

@property(readonly,strong) NSDictionary <NSString *, id<NSObject>> *updatesByKeyPath;

+ (instancetype)publishingActivity:(OCActivity *)activity;
+ (instancetype)unpublishActivityForIdentifier:(OCActivityIdentifier)identifier;
+ (instancetype)updatingActivityForIdentifier:(OCActivityIdentifier)identifier;

+ (instancetype)publishingActivityFor:(id<OCActivitySource>)source;
+ (instancetype)unpublishActivityFor:(id<OCActivitySource>)source;
+ (instancetype)updatingActivityFor:(id<OCActivitySource>)source;

- (instancetype)withStatusMessage:(NSString *)statusMessage;
- (instancetype)withProgress:(nullable NSProgress *)progress;
- (instancetype)withState:(OCActivityState)state;

@end

NS_ASSUME_NONNULL_END
