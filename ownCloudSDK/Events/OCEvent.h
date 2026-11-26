//
//  OCEvent.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 07.02.18.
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
#import "OCTypes.h"

typedef NSString* OCEventHandlerIdentifier;
typedef NSString* OCEventUserInfoKey NS_TYPED_ENUM;

typedef NS_ENUM(NSUInteger, OCEventType)
{
	OCEventTypeNone,

	// Creation
	OCEventTypeCreateFolder = 1,
	// reserved (previously the never used OCEventTypeCreateEmptyFile)

	// Modification
	OCEventTypeMove = 3,
	OCEventTypeCopy,
	OCEventTypeDelete,

	// File Transfers
	OCEventTypeUpload,
	OCEventTypeDownload,

	// Metadata
	OCEventTypeRetrieveThumbnail,
	OCEventTypeRetrieveItemList,
	OCEventTypeRetrieveShares,
	OCEventTypeUpdate,

	// Sharing
	OCEventTypeCreateShare,
	OCEventTypeUpdateShare,
	OCEventTypeDeleteShare,
	OCEventTypeDecideOnShare,

	// Issues
	OCEventTypeIssueResponse,

	// Report
	OCEventTypeFilterFiles,

	// Wakeup
	OCEventTypeWakeupSyncRecord,

	// Search
	OCEventTypeSearch
} __attribute__((enum_extensibility(closed)));

@class OCEvent;
@class OCEventTarget;
@class OCFile;

NS_ASSUME_NONNULL_BEGIN

@protocol OCEventHandler <NSObject>

- (void)handleEvent:(OCEvent *)event sender:(id)sender;

@end

typedef void(^OCEventHandlerBlock)(OCEvent *event, id sender);
typedef NSString* OCEventUUID;

@interface OCEvent : NSObject <NSSecureCoding>
{
	OCEventType _eventType;
	OCEventUUID _uuid;

	NSDictionary<OCEventUserInfoKey,id<NSObject,NSSecureCoding>> *_userInfo;
	NSDictionary<OCEventUserInfoKey,id> *_ephermalUserInfo;

	OCDriveID _driveID;
	OCPath _path;
	NSInteger _depth;

	NSString *_mimeType;
	NSError *_error;
	id<NSObject,NSSecureCoding>  _result;

	OCDatabaseID _databaseID;
}

@property(nonatomic,class,readonly,strong) NSSet<Class> *safeClasses;

@property(assign) OCEventType eventType;	//!< The type of event this object describes.
@property(nullable,strong,readonly) OCEventUUID uuid; //!< Unique UUID used to prevent OCEvent duplicates

@property(nullable,readonly) NSDictionary<OCEventUserInfoKey,id<NSObject,NSSecureCoding>> *userInfo;	//!< The userInfo value of the OCEventTarget used to create this event.
@property(nullable,readonly) NSDictionary<OCEventUserInfoKey,id> *ephermalUserInfo; //!< The ephermalUserInfo value of the OCEventTarget used to create this event.

@property(nullable,strong) OCDriveID driveID;	//!< Used by OCEventTypeRetrieveItemList.
@property(nullable,strong) OCPath path;		//!< Used by OCEventTypeRetrieveItemList.
@property(assign) NSInteger depth;		//!< Used by OCEventTypeRetrieveItemList.

@property(nullable,strong) NSString *mimeType;
@property(nullable,strong) OCFile *file;

@property(nullable,strong) NSError *error;
@property(nullable,strong) id<NSObject,NSSecureCoding> result;

@property(nullable,strong) OCDatabaseID databaseID; //!< Used by OCDatabase to track an event. (ephermal)

#pragma mark - Event handler registration / resolution
+ (void)registerEventHandler:(nullable id <OCEventHandler>)eventHandler forIdentifier:(OCEventHandlerIdentifier)eventHandlerIdentifier; //!< Registers an event handler for a particular name. Remove with a nil value for eventHandler.
+ (void)unregisterEventHandlerForIdentifier:(OCEventHandlerIdentifier)eventHandlerIdentifier; //!< Unregister an event handler.
+ (nullable id <OCEventHandler>)eventHandlerWithIdentifier:(OCEventHandlerIdentifier)eventHandlerIdentifier; //!< Retrieves the event handler stored for a particular identifier.

#pragma mark - Creating events
+ (instancetype)eventForEventTarget:(OCEventTarget *)eventTarget type:(OCEventType)eventType uuid:(nullable OCEventUUID)uuid attributes:(nullable NSDictionary *)attributes; //!< Creates an event using the userInfo and ephermalUserInfo from the supplied eventTarget as well as the passed in type and attributes.

+ (instancetype)eventWithType:(OCEventType)eventType userInfo:(nullable NSDictionary<OCEventUserInfoKey,id<NSSecureCoding>> *)userInfo ephermalUserInfo:(nullable NSDictionary<OCEventUserInfoKey,id> *)ephermalUserInfo result:(nullable id)result; //!< Creates an event using of the specified type using the provided userInfo and ephermalUserInfo

#pragma mark - Serialization tools
+ (nullable instancetype)eventFromSerializedData:(NSData *)serializedData;
- (nullable NSData *)serializedData;

@end

extern OCEventUserInfoKey OCEventUserInfoKeyItem;
extern OCEventUserInfoKey OCEventUserInfoKeyItemVersionIdentifier;
extern OCEventUserInfoKey OCEventUserInfoKeySelector;
extern OCEventUserInfoKey OCEventUserInfoDriveID;
extern OCEventUserInfoKey OCEventUserInfoKeyActionTrackingID;

NS_ASSUME_NONNULL_END

