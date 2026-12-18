//
//  OCIssueChoice.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.06.18.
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
#import "OCIssue.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^OCIssueChoiceHandler)(OCIssue *issue, OCIssueChoice *choice);

typedef NS_ENUM(NSInteger,OCIssueChoiceType)
{
	OCIssueChoiceTypeCancel,
	OCIssueChoiceTypeRegular,
	OCIssueChoiceTypeDefault,
	OCIssueChoiceTypeDestructive
} __attribute__((enum_extensibility(closed)));

@interface OCIssueChoice : NSObject

@property(assign) OCIssueChoiceType type;

@property(strong,nullable) NSString *identifier;

@property(strong,nullable) NSString *label;
@property(copy,nullable) OCIssueChoiceHandler choiceHandler;

@property(strong,nullable) NSError *autoChoiceForError;

@property(strong,nullable) id<NSObject> userInfo;

+ (instancetype)choiceWithType:(OCIssueChoiceType)type identifier:(nullable NSString *)identifier label:(nullable NSString *)label userInfo:(nullable id<NSObject>)userInfo handler:(nullable OCIssueChoiceHandler)handler;

+ (instancetype)choiceWithType:(OCIssueChoiceType)type label:(nullable NSString *)label handler:(nullable OCIssueChoiceHandler)handler;

@end

NS_ASSUME_NONNULL_END
