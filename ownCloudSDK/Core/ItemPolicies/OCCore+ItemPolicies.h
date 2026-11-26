//
//  OCCore+ItemPolicies.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 10.07.19.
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

#import "OCCore.h"
#import "OCItemPolicyProcessor.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_OPTIONS(NSUInteger, OCCoreItemPolicyOption)
{
	OCCoreItemPolicyOptionNone = 0,
	OCCoreItemPolicyOptionSkipTrigger = 1<<0
};

@interface OCCore (ItemPolicies)

#pragma mark - Administration
- (void)addItemPolicy:(OCItemPolicy *)policy options:(OCCoreItemPolicyOption)options completionHandler:(nullable OCCoreCompletionHandler)completionHandler;
- (void)updateItemPolicy:(OCItemPolicy *)policy options:(OCCoreItemPolicyOption)options completionHandler:(nullable OCCoreCompletionHandler)completionHandler;
- (void)removeItemPolicy:(OCItemPolicy *)policy options:(OCCoreItemPolicyOption)options completionHandler:(nullable OCCoreCompletionHandler)completionHandler;

- (void)addItemPolicyProcessor:(OCItemPolicyProcessor *)processor;
- (void)removeItemPolicyProcessor:(OCItemPolicyProcessor *)processor;

- (nullable OCItemPolicyProcessor *)itemPolicyProcessorForKind:(OCItemPolicyKind)kind;

- (void)retrievePoliciesOfKind:(nullable OCItemPolicyKind)kind affectingItem:(nullable OCItem *)item includeInternal:(BOOL)includeInternal completionHandler:(void(^)(NSError * _Nullable error, NSArray<OCItemPolicy *> * _Nullable policies))completionHandler;

#pragma mark - Policy application
- (void)runProtectedPolicyProcessorsForTrigger:(OCItemPolicyProcessorTrigger)triggerMask;
- (void)runPolicyProcessorsForTrigger:(OCItemPolicyProcessorTrigger)triggerMask;

- (void)runPolicyProcessorsOnNewUpdatedAndDeletedItems:(NSArray <OCItem *> *)items forTrigger:(OCItemPolicyProcessorTrigger)triggerMask;

#pragma mark - Setup & teardown
- (void)setupItemPolicies;
- (void)teardownItemPolicies;

@end

extern OCIPCNotificationName OCIPCNotificationNameItemPoliciesChangedPrefix;
extern NSNotificationName OCCoreItemPoliciesChangedNotification;

extern NSErrorUserInfoKey OCErrorItemPoliciesKey;

NS_ASSUME_NONNULL_END
