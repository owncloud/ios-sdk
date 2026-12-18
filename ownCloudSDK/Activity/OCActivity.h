//
//  OCActivity.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 24.01.19.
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

#import <Foundation/Foundation.h>
#import "OCIssue.h"

typedef NSString* OCActivityIdentifier NS_TYPED_ENUM;

typedef NS_ENUM(NSUInteger, OCActivityState)
{
	OCActivityStatePending,	//!< Activity is pending
	OCActivityStateRunning, //!< Activity is being executed
	OCActivityStatePaused,  //!< Activity is paused
	OCActivityStateFailed	//!< Activity has failed (and optionally awaits resolution)
};

NS_ASSUME_NONNULL_BEGIN

@class OCActivity;
@class OCActivityUpdate;

@protocol OCActivitySource

@required
@property(readonly,nonatomic) OCActivityIdentifier activityIdentifier; //!< Returns an identifier uniquely identifying the source's activity.

@optional
- (OCActivity *)provideActivity; //!< Returns a new instance of OCActivity representing the source's activity.

@end

@interface OCActivity : NSObject
{
	OCActivityIdentifier _identifier;

	OCActivityState _state;

	NSInteger _ranking;

	NSString *_localizedDescription;
	NSString *_localizedStatusMessage;

	NSProgress *_progress;

	OCIssue *_issue;

	BOOL _isCancellable;
}

@property(strong) OCActivityIdentifier identifier; //!< Identifier uniquely identifying an activity

@property(assign,nonatomic) OCActivityState state; //!< State of the activity

@property(assign) NSInteger ranking; //!< Lower numbers for higher prioritized items

@property(strong) NSString *localizedDescription; //!< Localized description of the activity (f.ex. "Copying party.jpg to Photos..")
@property(nullable,strong) NSString *localizedStatusMessage; //!< Localized message describing the status of the activity (f.ex. "Waiting for response..")

@property(nullable,strong) NSProgress *progress; //!< Progress information on the activity

@property(nullable,strong) OCIssue *issue; //!< If .state is failed, an issue that can be used to resolve the failure (optional)

@property(assign) BOOL isCancellable; //!< If YES, the activity can be cancelled

+ (instancetype)withIdentifier:(OCActivityIdentifier)identifier description:(NSString *)description statusMessage:(nullable NSString *)statusMessage ranking:(NSInteger)ranking;

- (instancetype)initWithIdentifier:(OCActivityIdentifier)identifier;

- (nullable NSError *)applyUpdate:(OCActivityUpdate *)update; //!< Applies an update to the activity. Returns nil if the update could be applied, an error otherwise.
- (nullable NSError *)applyValue:(nullable id <NSObject>)value forKeyPath:(NSString *)keyPath; //!< Applies a new value to a keypath (entrypoint for subclassing)

- (void)cancel;

@end

NS_ASSUME_NONNULL_END
