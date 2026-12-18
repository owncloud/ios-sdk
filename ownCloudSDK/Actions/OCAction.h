//
//  OCAction.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 29.05.22.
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

#import <UIKit/UIKit.h>
#import "OCDataTypes.h"

NS_ASSUME_NONNULL_BEGIN

@class OCAction;

typedef NSString* OCActionIdentifier;
typedef NSString* OCActionVersion;

typedef NSString* OCActionPropertyKey NS_TYPED_ENUM;
typedef NSDictionary<OCActionPropertyKey,id>* OCActionProperties;

typedef NSString* OCActionRunOptionKey NS_TYPED_ENUM;
typedef NSDictionary<OCActionRunOptionKey,id>* OCActionRunOptions;

typedef void(^OCActionBlock)(OCAction *action, OCActionRunOptions _Nullable options, void(^completionHandler)(NSError * _Nullable error));

typedef NS_ENUM(NSInteger, OCActionType) {
	OCActionTypeRegular,
	OCActionTypeWarning,
	OCActionTypeDestructive
} __attribute__((enum_extensibility(closed)));

@interface OCAction : NSObject <OCDataItem, OCDataItemVersioning>

@property(strong, nullable) OCActionIdentifier identifier; //!< If set, returned as .dataItemReference.
@property(strong, nullable) OCActionVersion version; //!< If set, returned as .dataItemVersion.

@property(assign) OCActionType type;

@property(strong) OCActionProperties properties;

@property(strong) NSString *title;
@property(strong, nullable) UIImage *icon;

@property(copy, nullable) OCActionBlock actionBlock;

- (instancetype)initWithTitle:(NSString *)title icon:(nullable UIImage *)icon action:(nullable OCActionBlock)actionBlock;

- (void)runActionWithOptions:(nullable OCActionRunOptions)options completionHandler:(nullable void(^)(NSError * _Nullable error))completionHandler;

@end

NS_ASSUME_NONNULL_END
