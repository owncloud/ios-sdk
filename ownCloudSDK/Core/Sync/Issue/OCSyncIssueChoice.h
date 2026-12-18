//
//  OCSyncIssueChoice.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 19.12.18.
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
#import "OCIssueChoice.h"
#import "OCMessageChoice.h"

NS_ASSUME_NONNULL_BEGIN

typedef OCMessageChoiceIdentifier OCSyncIssueChoiceIdentifier;

typedef NS_ENUM(NSInteger,OCSyncIssueChoiceImpact)
{
	OCSyncIssueChoiceImpactNonDestructive,
	OCSyncIssueChoiceImpactDataLoss
};

@interface OCSyncIssueChoice : OCMessageChoice <NSSecureCoding>

@property(assign) OCSyncIssueChoiceImpact impact;

@property(strong) OCSyncIssueChoiceIdentifier identifier;

@property(nullable,strong) NSError *autoChoiceForError; //!< If a handler can resolve this error, it can pick this option automatically

+ (instancetype)choiceOfType:(OCIssueChoiceType)type impact:(OCSyncIssueChoiceImpact)impact identifier:(OCSyncIssueChoiceIdentifier)identifier label:(NSString *)label metaData:(nullable NSDictionary<NSString*, id<NSSecureCoding>> *)metaData;

+ (instancetype)okChoice;
+ (instancetype)retryChoice; //!< The OCSyncAction default implementation reschedules the record.
+ (instancetype)cancelChoiceWithImpact:(OCSyncIssueChoiceImpact)impact; //!< The OCSyncAction default implementation deschedules the record.

- (instancetype)withAutoChoiceForError:(NSError *)error; //!< See .autoChoiceForError

@end

extern OCSyncIssueChoiceIdentifier OCSyncIssueChoiceIdentifierOK;
extern OCSyncIssueChoiceIdentifier OCSyncIssueChoiceIdentifierRetry;
extern OCSyncIssueChoiceIdentifier OCSyncIssueChoiceIdentifierCancel;

NS_ASSUME_NONNULL_END
