//
//  OCTUSJob.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 29.04.20.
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
#import "OCTUSHeader.h"
#import "OCChecksum.h"
#import "OCEventTarget.h"
#import "OCDrive.h"

NS_ASSUME_NONNULL_BEGIN

@class OCTUSJobSegment;

@interface OCTUSJob : NSObject <NSSecureCoding>

@property(strong) OCTUSHeader *header;

@property(strong) NSURL *fileURL;
@property(strong) NSURL *segmentFolderURL;

@property(strong,nullable) NSNumber *uploadOffset;

@property(assign) NSUInteger maxSegmentSize;

@property(strong,nullable) NSURL *creationURL; //!< URL to direct creation requests to
@property(strong,nullable) NSURL *uploadURL; //!< URL to direct upload requests to

@property(strong,nullable) NSString *futureItemPath; //!< Future path of the item on the server (after upload)

@property(strong,nullable) NSString *fileName;
@property(strong,nullable) NSNumber *fileSize;
@property(strong,nullable) NSDate *fileModDate;
@property(strong,nullable) OCChecksum *fileChecksum;

@property(strong,nullable) OCDriveID fileDriveID;

@property(strong,nullable) OCEventTarget *eventTarget;

@property(strong,nullable) OCActionTrackingID trackingID;

- (instancetype)initWithHeader:(OCTUSHeader *)header segmentFolderURL:(NSURL *)segmentFolder fileURL:(NSURL *)fileURL creationURL:(NSURL *)creationURL trackingID:(nullable OCActionTrackingID)trackingID;

- (nullable OCTUSJobSegment *)requestSegmentFromOffset:(NSUInteger)offset withSize:(NSUInteger)size error:(NSError * _Nullable * _Nullable)outError;

- (void)destroy; //!< Erase the .segmentFolder

@end


@interface OCTUSJobSegment : NSObject <NSSecureCoding>

@property(assign) NSUInteger offset;
@property(assign) NSUInteger size;
@property(strong,nullable) NSURL *url;

@property(readonly,nonatomic) BOOL isValid;

@end


NS_ASSUME_NONNULL_END
