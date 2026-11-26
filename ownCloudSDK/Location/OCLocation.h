//
//  OCLocation.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 04.02.22.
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
#import "OCBookmark.h"
#import "OCDataTypes.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSString* OCLocationString; //!< DriveID + path encoded into a single string. Format should be assumed private.
typedef NSData* OCLocationData;

typedef NS_OPTIONS(NSInteger, OCLocationType) {
	OCLocationTypeUnknown = 0,
	
	OCLocationTypeFile	= (1 << 0),	//!< Location points to a file
	OCLocationTypeFolder	= (1 << 1),	//!< Location points to a folder
	OCLocationTypeDrive	= (1 << 2),	//!< Location points to a space or its root folder
	OCLocationTypeAccount	= (1 << 3)	//!< Location points to an entire account
};

@interface OCLocation : NSObject <NSSecureCoding, NSCopying, OCDataItem, OCDataItemVersioning>

@property(class,strong,readonly,nonatomic) OCLocation *legacyRootLocation;
+ (OCLocation *)legacyRootPath:(nullable OCPath)path;

+ (OCLocation *)withVFSPath:(nullable OCPath)path;

@property(strong,nullable) OCBookmarkUUID bookmarkUUID; //!< UUID of the account containing the location. A nil value represents the account managed by the receiver of the location.

@property(strong,nullable,nonatomic) OCDriveID driveID; //!< DriveID of the drive. A nil value indicates a legacy WebDAV endpoint path.
@property(strong,nullable) OCPath path; //!< The path of the location inside the drive and account.

@property(strong,nullable) OCFileID fileID; //!< File ID of the object at the location

- (instancetype)initWithDriveID:(nullable OCDriveID)driveID path:(nullable OCPath)path;
- (instancetype)initWithBookmarkUUID:(nullable OCBookmarkUUID)bookmarkUUID driveID:(nullable OCDriveID)driveID path:(nullable OCPath)path;

#pragma mark - Tools
@property(strong,nullable,readonly,nonatomic) OCLocation *parentLocation; //! Returns nil if .path is nil
@property(strong,nullable,readonly,nonatomic) OCLocation *normalizedDirectoryPathLocation;
@property(strong,nullable,readonly,nonatomic) OCLocation *normalizedFilePathLocation;
@property(strong,nullable,readonly,nonatomic) NSString *lastPathComponent;

@property(readonly,nonatomic) BOOL isRoot;
@property(readonly,nonatomic) BOOL isDriveRoot;
@property(readonly,nonatomic) OCLocationType type;

+ (BOOL)driveID:(nullable OCDriveID)driveID1 isEqualDriveID:(nullable OCDriveID)driveID2;

- (BOOL)isLocatedIn:(nullable OCLocation *)location;

#pragma mark - En-/Decoding as unified string
@property(strong,readonly,nonatomic) OCLocationString string;
+ (nullable instancetype)fromString:(OCLocationString)string;

#pragma mark - En-/Decoding to opaque data
@property(strong,readonly,nullable,nonatomic) OCLocationData data;
+ (nullable instancetype)fromData:(OCLocationData)data;

@end

extern NSString* OCLocationDataTypeIdentifier;

NS_ASSUME_NONNULL_END
