//
//  OCSyncActionUpload.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 06.09.18.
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

#import "OCSyncAction.h"

@interface OCSyncActionUpload : OCSyncAction <OCSyncActionOptions>

@property(strong) OCItem *parentItem;

@property(strong) OCItem *replaceItem;

@property(strong) NSURL *importFileURL;
@property(assign) BOOL importFileIsTemporaryAlongsideCopy;
@property(strong) OCChecksum *importFileChecksum;

@property(strong) NSString *filename;

@property(strong) NSURL *uploadCopyFileURL; //!< COW-clone of the file to import, made just before upload, so the file *can* be updated while uploading

- (instancetype)initWithUploadItem:(OCItem *)uploadItem parentItem:(OCItem *)parentItem filename:(NSString *)filename importFileURL:(NSURL *)importFileURL isTemporaryCopy:(BOOL)isTemporaryCopy options:(NSDictionary<OCCoreOption,id> *)options;

@end

extern OCSyncActionCategory OCSyncActionCategoryUpload; //!< Action category for uploads
extern OCSyncActionCategory OCSyncActionCategoryUploadWifiOnly; //!< Action category for uploads via WiFi
extern OCSyncActionCategory OCSyncActionCategoryUploadWifiAndCellular; //!< Action category for uploads via WiFi and Cellular
