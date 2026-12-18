//
//  OCCoreItemList.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 02.04.18.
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
#import "OCItem.h"

typedef NS_ENUM(NSUInteger, OCCoreItemListState)
{
	OCCoreItemListStateNew,
	OCCoreItemListStateStarted,
	OCCoreItemListStateSuccess,
	OCCoreItemListStateFailed
};

@interface OCCoreItemList : NSObject
{
	OCCoreItemListState _state;

	NSArray <OCItem *> *_items;
	NSMutableDictionary <OCPath, OCItem *> *_itemsByPath;
	NSSet <OCPath> *_itemPathsSet;

	NSMutableDictionary <OCFileID, OCItem *> *_itemsByFileID;
	NSSet <OCFileID> *_itemFileIDsSet;

	NSMutableDictionary <OCLocalID, OCItem *> *_itemsByLocalID;
	NSSet <OCLocalID> *_itemLocalIDsSet;

	NSMutableDictionary <OCPath, NSMutableArray<OCItem *> *> *_itemsByParentPaths;
	NSSet <OCPath> *_itemParentPaths;

	NSMutableDictionary<OCDriveID, OCCoreItemList *> *_itemListsByDriveID;

	NSError *_error;
}

@property(assign) OCCoreItemListState state;

@property(strong,nonatomic) NSArray <OCItem *> *items;

@property(readonly,strong,nonatomic) NSMutableDictionary <OCPath, OCItem *> *itemsByPath;
@property(readonly,strong,nonatomic) NSSet <OCPath> *itemPathsSet;

@property(readonly,strong,nonatomic) NSMutableDictionary <OCFileID, OCItem *> *itemsByFileID;
@property(readonly,strong,nonatomic) NSSet <OCFileID> *itemFileIDsSet;

@property(readonly,strong,nonatomic) NSMutableDictionary <OCLocalID, OCItem *> *itemsByLocalID;
@property(readonly,strong,nonatomic) NSSet <OCLocalID> *itemLocalIDsSet;

@property(readonly,strong,nonatomic) NSMutableDictionary <OCPath, NSMutableArray<OCItem *> *> *itemsByParentPaths;
@property(readonly,strong,nonatomic) NSSet <OCPath> *itemParentPaths;

@property(readonly,strong,nonatomic) NSMutableDictionary<OCDriveID, OCCoreItemList *> *itemListsByDriveID;

@property(strong) NSError *error;

+ (instancetype)itemListWithItems:(NSArray <OCItem *> *)items;

- (void)updateWithError:(NSError *)error items:(NSArray <OCItem *> *)items;

@end
