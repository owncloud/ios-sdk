//
//  OCDrive.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 31.01.22.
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
#import "OCTypes.h"
#import "OCQuota.h"
#import "OCDataTypes.h"
#import "OCIdentity.h"

@class GADrive;
@class OCLocation;
@class GAPermission;

NS_ASSUME_NONNULL_BEGIN

typedef NSString *OCDriveType NS_TYPED_ENUM;
typedef NSString* OCDriveAlias;

typedef NSString* OCDriveSpecialType NS_TYPED_ENUM;

typedef NSString* OCDriveProperty NS_TYPED_ENUM;

typedef NSString* OCDriveTemplate NS_TYPED_ENUM;

typedef NSString* OCDriveResource NS_TYPED_ENUM;

typedef NS_ENUM(NSInteger, OCDriveDetachedState)
{
	OCDriveDetachedStateNone,

	OCDriveDetachedStateNew,		//!< Initial state when a drive has been detected as detached, before further examination
	OCDriveDetachedStateHasUserChanges,	//!< The detached drive has user changes and should be retained (not implemented yet)
	OCDriveDetachedStateRetain,		//!< The detached drive should be retained (not implemented yet)
	OCDriveDetachedStateItemsRemoved,	//!< The detached drive's items have been marked as removed in the database and both database and files will be disposed of through the vacuum item policy
	OCDriveDetachedStateDisposable		//!< The detached drive and its items on disk and in the database can be disposed of (not implemented yet)
};

@interface OCDrive : NSObject <NSSecureCoding, OCDataItem, OCDataItemVersioning>

@property(strong) OCDriveID identifier;
@property(strong) OCDriveType type;

@property(readonly,nonatomic,nullable) OCDriveSpecialType specialType; //!< Convenience accessor to determine if a drive is the personal or shares jail drive.

@property(readonly,nonatomic) BOOL isDisabled;

@property(strong,nullable,nonatomic) NSString *name; //!< Name of the drive/space
@property(strong,nullable) NSString *desc; //!< Description ("subtitle") of the drive/space. A long-form "description" can be stored inside the space as ".space/readme.md".

@property(strong,nullable) NSURL *davRootURL;

@property(strong,nullable) GAQuota *quota;

@property(strong,nullable) GADrive *gaDrive;

@property(assign) OCSeed seed;

@property(strong,nonatomic,readonly) OCLocation *rootLocation;
@property(strong,nonatomic,readonly) OCFileETag rootETag;

@property(strong,nonatomic,nullable,readonly) NSArray<GAPermission *> *permissions;

#pragma mark - Detached management
@property(readonly,nonatomic) BOOL isDetached;
@property(assign) OCDriveDetachedState detachedState;
@property(strong,nullable) NSDate *detachedSinceDate;

#pragma mark - Instantiation
+ (instancetype)driveFromGADrive:(GADrive *)drive; //!< oCIS drive, initialized from a GADrive instance

#pragma mark - Comparison
- (BOOL)isSubstantiallyDifferentFrom:(OCDrive *)drive;

#pragma mark - API Switches
@property(assign,nonatomic) BOOL isOnKiteworksServer; //!< Returns YES if the drive is on a Kiteworks server.

@end

extern OCDriveType OCDriveTypePersonal; //!< A users personal space
extern OCDriveType OCDriveTypeVirtual;	//!< Virtual space containing all items shared with the user
extern OCDriveType OCDriveTypeProject;	//!< Regular spaces
extern OCDriveType OCDriveTypeMountpoint; //!< Accepted shared items
extern OCDriveType OCDriveTypeShare;

extern OCDriveSpecialType OCDriveSpecialTypePersonal;	//!< The user's personal space
extern OCDriveSpecialType OCDriveSpecialTypeShares;	//!< The Shares Jail space
extern OCDriveSpecialType OCDriveSpecialTypeSpace;	//!< Regular project spaces

extern OCDriveProperty OCDrivePropertyName; //!< The name of the space
extern OCDriveProperty OCDrivePropertyDescription; //!< The description of the space
extern OCDriveProperty OCDrivePropertyQuotaTotal; //!< The quota total of / space available in the space in bytes

extern OCDriveID OCDriveIDSharesJail; //!< The static UUID of the Shares Jail

extern OCDriveTemplate OCDriveTemplateDefault; //!< The default template

extern OCDriveResource OCDriveResourceCoverImage; //!< The cover image of a drive/space
extern OCDriveResource OCDriveResourceCoverDescription; //!< The MD description of a drive/space
extern OCDriveResource OCDriveResourceSpaceFolder; //!< The folder typically used to store a drive's/space's cover image and/or MD description.

#define OCDriveIDNil ((OCDriveID)NSNull.null)
#define OCDriveIDWrap(driveID) ((OCDriveID)((driveID == nil) ? OCDriveIDNil : driveID))
#define OCDriveIDUnwrap(driveID) ((OCDriveID)(((driveID!=nil) && [driveID isKindOfClass:NSNull.class]) ? nil : driveID))
#define OCDriveIDIsIdentical(driveID1,driveID2) ((OCDriveIDUnwrap(driveID1)==OCDriveIDUnwrap(driveID2)) || [driveID1 isEqual:driveID2])

NS_ASSUME_NONNULL_END

