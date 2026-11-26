//
//  OCSyncIssue.h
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
#import "OCIssue.h"
#import "OCSyncIssueChoice.h"
#import "OCTypes.h"
#import "OCEvent.h"
#import "OCMessage.h"
#import "OCMessageTemplate.h"

@class OCSyncRecord;
@class OCWaitConditionIssue;

NS_ASSUME_NONNULL_BEGIN

typedef NSUUID* OCSyncIssueUUID;
typedef NSDictionary<NSString*,id<NSSecureCoding>>* OCSyncIssueMetadata;
typedef NSDictionary<NSString*,id<NSSecureCoding>>* OCSyncIssueRoutingInfo;

@interface OCSyncIssue : NSObject <NSSecureCoding>

@property(strong,nullable) OCSyncRecordID syncRecordID;
@property(strong,nullable) OCEventTarget *eventTarget;

@property(readonly,strong) NSDate *creationDate;
@property(readonly,strong) OCSyncIssueUUID uuid;

@property(assign) OCIssueLevel level;

@property(strong) NSString *localizedTitle;
@property(nullable,strong) NSString *localizedDescription;

@property(strong,nullable) OCMessageTemplateIdentifier templateIdentifier; //!< Identifier used to categorize the issue
@property(assign) BOOL muted; //!< Mutes messages created from this sync issue

@property(nullable,strong) OCSyncIssueMetadata metaData;

@property(nullable,strong) OCSyncIssueRoutingInfo routingInfo; //!< Internal, do not use

@property(strong) NSArray <OCSyncIssueChoice *> *choices;

#pragma mark - Sync Engine issues
+ (instancetype)issueForSyncRecord:(OCSyncRecord *)syncRecord level:(OCIssueLevel)level title:(NSString *)title description:(nullable NSString *)description metaData:(nullable NSDictionary<NSString*, id<NSSecureCoding>> *)metaData choices:(NSArray <OCSyncIssueChoice *> *)choices;

+ (nullable instancetype)issueFromTemplate:(OCMessageTemplateIdentifier)templateIdentifier forSyncRecord:(OCSyncRecord *)syncRecord level:(OCIssueLevel)level title:(NSString *)title description:(nullable NSString *)description metaData:(nullable NSDictionary<NSString*, id<NSSecureCoding>> *)metaData;

#pragma mark - Other issues
+ (instancetype)issueFromTarget:(nullable OCEventTarget *)eventTarget withLevel:(OCIssueLevel)level title:(NSString *)title description:(nullable NSString *)description metaData:(nullable NSDictionary<NSString*, id<NSSecureCoding>> *)metaData choices:(NSArray <OCSyncIssueChoice *> *)choices;

- (OCSyncIssue *)mapAutoChoiceErrors:(NSDictionary<OCSyncIssueChoiceIdentifier, NSError *> *)choiceToAutoChoiceErrorMap;
- (void)setAutoChoiceError:(NSError *)error forChoiceWithIdentifier:(OCSyncIssueChoiceIdentifier)choiceIdentifier;

- (nullable OCSyncIssueChoice *)choiceWithIdentifier:(OCSyncIssueChoiceIdentifier)choiceIdentifier;

- (OCWaitConditionIssue *)makeWaitCondition; //!< Makes a wait condition wrapping the issue

@end

extern OCEventUserInfoKey OCEventUserInfoKeySyncIssue;

NS_ASSUME_NONNULL_END
