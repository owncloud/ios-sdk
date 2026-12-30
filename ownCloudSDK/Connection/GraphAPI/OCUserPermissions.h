//
//  OCUserPermissions.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 04.02.25.
//  Copyright © 2025 ownCloud GmbH. All rights reserved.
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

typedef NSString* OCUserPermissionIdentifier; //!< String representing a permission ("right") the user has to perform specific actions on the server

NS_ASSUME_NONNULL_BEGIN

@interface OCUserPermissions : NSObject

// MARK: - Initializer
- (instancetype)initWith:(NSArray<OCUserPermissionIdentifier> *)permissionIDs;

// MARK: - Permissions
@property(readonly,strong) NSArray<OCUserPermissionIdentifier> *identifiers;
@property(readonly) BOOL canCreateSpaces;
@property(readonly) BOOL canEditSpaces;
@property(readonly) BOOL canDisableSpaces;

@end

NS_ASSUME_NONNULL_END
