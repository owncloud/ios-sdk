//
//  OCDiagnosticNode.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.07.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

NS_ASSUME_NONNULL_BEGIN

@class OCDiagnosticContext;

typedef NS_ENUM(NSUInteger, OCDiagnosticNodeType)
{
	OCDiagnosticNodeTypeInfo,
	OCDiagnosticNodeTypeAction,
	OCDiagnosticNodeTypeGroup
} __attribute__((enum_extensibility(closed)));

typedef void(^OCDiagnosticNodeAction)(OCDiagnosticContext * _Nullable context);

typedef NSString* OCDiagnosticNodeIdentifier NS_TYPED_ENUM;

@interface OCDiagnosticNode : NSObject

@property(strong,nullable) OCDiagnosticNodeIdentifier identifier;

@property(readonly,nonatomic) OCDiagnosticNodeType type;

@property(strong,nullable) NSString *label;
@property(strong,nullable) NSString *content;

@property(copy,nullable) OCDiagnosticNodeAction action;

@property(strong,nonatomic,nullable) NSArray<OCDiagnosticNode *> *children;

@property(readonly,nonatomic) BOOL isEmpty;

+ (instancetype)withLabel:(NSString *)label content:(nullable NSString *)content;
+ (instancetype)withLabel:(NSString *)label action:(nullable OCDiagnosticNodeAction)action;
+ (instancetype)withLabel:(NSString *)label children:(nullable NSArray<OCDiagnosticNode *> *)children;

- (instancetype)withIdentifier:(nullable OCDiagnosticNodeIdentifier)identifier;

- (nullable NSString *)composeMarkdown;

@end

NS_ASSUME_NONNULL_END
