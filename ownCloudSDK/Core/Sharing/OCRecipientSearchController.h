//
//  OCRecipientSearchController.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 13.03.19.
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

#import "OCCore.h"
#import "OCIdentity.h"

NS_ASSUME_NONNULL_BEGIN

@class OCRecipientSearchController;

@protocol OCRecipientSearchControllerDelegate <NSObject>

- (void)searchControllerHasNewResults:(OCRecipientSearchController *)searchController error:(nullable NSError *)error; //!< Called whenever the search controller has new results or encountered an error.

@optional
- (void)searchController:(OCRecipientSearchController *)searchController isWaitingForResults:(BOOL)isSearching; //!< Called to indicate whether the search controller is waiting for results. Can be used to indicate activity in the UI (like a progress spinner).

@end

@interface OCRecipientSearchController : NSObject

@property(readonly,weak) OCCore *core;

@property(assign,nonatomic) NSUInteger minimumSearchTermLength; //!< If the string stored in the searchTerm property has lesser length, search won't be triggered
@property(nullable,strong,nonatomic) NSString *searchTerm; //!< The search term to search for
@property(nullable,strong,nonatomic) NSArray <OCShareTypeID> *shareTypes; //!< The share types to consider in the search

@property(assign,nonatomic) NSUInteger maximumResultCount; //!< The maximum number of results to return
@property(assign,nonatomic) BOOL isWaitingForResults; //!< YES if the search controller is waiting for a result.

@property(nullable,strong,nonatomic) NSArray <OCIdentity *> *recipients; //!< The recipients returned from the server
@property(nullable,strong,nonatomic) OCDataSource *recipientsDataSource; //!< Data source wrapping .recipients and .isWaitingForResults

@property(weak) id<OCRecipientSearchControllerDelegate> delegate; //!< Delegate receiving events. Alternatively, it's also possible to KVO-observe this class' properties.

- (instancetype)initWithCore:(OCCore *)core item:(OCItem *)item; //!< Create a new instance with the provided core, suitable for searching recipients for the provided item.

- (void)search; //!< Trigger a rate-limited search. Is automatically called whenever searchTerm or shareTypes are changed.

@end

NS_ASSUME_NONNULL_END
