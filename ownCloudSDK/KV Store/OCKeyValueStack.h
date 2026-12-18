//
//  OCKeyValueStack.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.08.19.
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
#import "OCClaim.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCKeyValueStack : NSObject <NSSecureCoding>

- (void)pushObject:(nullable id<NSSecureCoding>)object withClaim:(OCClaim *)claim;
- (void)popObjectWithClaimID:(OCClaimIdentifier)claimIdentifier;

- (BOOL)determineFirstValidObject:(id _Nullable * _Nullable)outObject claimIdentifier:(OCClaimIdentifier _Nullable * _Nullable)outClaimIdentifier removedInvalidEntries:(BOOL * _Nullable)outRemovedInvalidEntries;

@end

NS_ASSUME_NONNULL_END
