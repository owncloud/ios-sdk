//
//  OCBookmarkManager.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 08.06.18.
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
#import "OCBookmark.h"
#import "OCIPNotificationCenter.h"
#import "OCDataSource.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCBookmarkManager : NSObject
{
	NSMutableArray<OCBookmark *> *_bookmarks;
}

@property(strong) NSArray<OCBookmark *> *bookmarks;
@property(readonly,nonatomic) NSURL *bookmarkStoreURL;

#pragma mark - Shared instance
@property(class, readonly, strong, nonatomic) OCBookmarkManager *sharedBookmarkManager;

#pragma mark - Bookmark storage
- (void)loadBookmarks;
- (void)saveBookmarks;

#pragma mark - Change notification
- (void)postLocalChangeNotification; //!< Posts a notification to observers in the current process that the bookmark list has changed. You usually don't have to call this. OCBookmarkManager will call this method when needed, so you usually shouldn't call this method.
- (void)postRemoteChangeNotification;//!< Posts a notification to observers in other processes that the bookmark list has changed. You usually don't have to call this. OCBookmarkManager will call this method when needed, so you usually shouldn't call this method.

#pragma mark - List mutations
- (void)addBookmark:(OCBookmark *)bookmark;
- (void)removeBookmark:(OCBookmark *)bookmark;

- (void)moveBookmarkFrom:(NSUInteger)fromIndex to:(NSUInteger)toIndex;

- (BOOL)updateBookmark:(OCBookmark *)bookmark; //!< Notify the manager that properties of the bookmark have been changed. Will return YES if the bookmark is managed by the manager, NO if it's not.

- (void)replaceBookmarks:(NSArray<OCBookmark *> *)bookmarks; //!< Replace current .bookmarks with the provided bookmarks, update .bookmarksDatasource and -saveBookmarks.

#pragma mark - Data sources
@property(readonly, nonatomic, strong) OCDataSource *bookmarksDatasource;

#pragma mark - Acessing bookmarks
- (nullable OCBookmark *)bookmarkAtIndex:(NSUInteger)index;
- (nullable OCBookmark *)bookmarkForUUID:(OCBookmarkUUID)uuid;
- (nullable OCBookmark *)bookmarkForUUIDString:(OCBookmarkUUIDString)uuidString;

@end

extern NSNotificationName OCBookmarkManagerListChanged;
extern OCIPCNotificationName OCIPCNotificationNameBookmarkManagerListChanged;

NS_ASSUME_NONNULL_END
