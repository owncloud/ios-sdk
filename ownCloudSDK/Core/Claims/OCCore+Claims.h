//
//  OCCore+Claims.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 29.07.19.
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
#import "OCClaim.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger, OCCoreClaimPurpose)
{
	OCCoreClaimPurposeNone, //!< No purpose for a claim - returns nil
	OCCoreClaimPurposeView	//!< Temporary claim suitable for viewing
};

@interface OCCore (Claims)

- (void)addClaim:(OCClaim *)claim onItem:(OCItem *)item refreshItem:(BOOL)refreshItem completionHandler:(nullable OCCoreClaimCompletionHandler)completionHandler;

- (void)removeClaim:(OCClaim *)claim onItem:(OCItem *)item refreshItem:(BOOL)refreshItem completionHandler:(nullable OCCoreClaimCompletionHandler)completionHandler;

- (void)removeClaimWithIdentifier:(OCClaimIdentifier)claimIdentifier onItem:(OCItem *)item refreshItem:(BOOL)refreshItem completionHandler:(nullable OCCoreClaimCompletionHandler)completionHandler;

- (void)removeClaimsWithExplicitIdentifier:(OCClaimExplicitIdentifier)claimExplicitIdentifier onItem:(OCItem *)item refreshItem:(BOOL)refreshItem completionHandler:(nullable OCCoreClaimCompletionHandler)completionHandler;

- (nullable OCClaim *)generateTemporaryClaimForPurpose:(OCCoreClaimPurpose)purpose;
- (void)removeClaim:(OCClaim *)claim onItem:(OCItem *)item afterDeallocationOf:(NSArray *)objects; //!< Removes the claim when all provided objects have been removed. Can be called repeatedly and works additively.

@end

NS_ASSUME_NONNULL_END
