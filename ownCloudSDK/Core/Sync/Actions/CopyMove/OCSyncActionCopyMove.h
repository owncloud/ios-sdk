//
//  OCSyncActionCopyMove.h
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

NS_ASSUME_NONNULL_BEGIN

@interface OCSyncActionCopyMove : OCSyncAction

@property(strong) NSString *targetName;
@property(strong) OCItem *targetParentItem;

@property(strong) OCItem *processingItem;

@property(assign) BOOL isRename;
@property(nullable,strong) NSArray <OCLocalID> *associatedItemLocalIDs;
@property(nullable,strong) NSSet <OCSyncLaneTag> *associatedItemLaneTags;

- (instancetype)initWithItem:(OCItem *)item targetName:(NSString *)targetName targetParentItem:(OCItem *)targetParentItem isRename:(BOOL)isRename;

@end

@interface OCSyncActionCopy : OCSyncActionCopyMove
@end

@interface OCSyncActionMove : OCSyncActionCopyMove
@end

NS_ASSUME_NONNULL_END
