//
//  OCSyncRecordActivity.h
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

#import "OCActivity.h"
#import "OCCore.h"
#import "OCSyncRecord.h"
#import "OCTypes.h"
#import "OCLogTag.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCSyncRecordActivity : OCActivity

@property(strong) OCSyncRecordID recordID;

@property(assign) OCEventType type;
@property(assign,nonatomic) OCSyncRecordState recordState;
@property(assign,nonatomic) BOOL waitingForUser;
@property(nullable,strong,nonatomic) NSString *waitConditionDescription;

- (instancetype)initWithSyncRecord:(OCSyncRecord *)syncRecord identifier:(OCActivityIdentifier)identifier;

@end

@interface OCActivityUpdate (OCSyncRecord)

- (instancetype)withSyncRecord:(OCSyncRecord *)syncRecord;

@end

NS_ASSUME_NONNULL_END
