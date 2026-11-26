//
//  OCCertificateDetailsViewNode.h
//  ownCloudUI
//
//  Created by Felix Schwarz on 13.03.18.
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

#import <UIKit/UIKit.h>
#import <ownCloudSDK/OCCertificate.h>

NS_ASSUME_NONNULL_BEGIN

typedef NSString* OCCertificateDetailsColor;
typedef NSString* OCCertificateDetailUniqueID;

typedef NS_ENUM(NSInteger, OCCertificateChangeType)
{
	OCCertificateChangeTypeNone,
	OCCertificateChangeTypeChanged,
	OCCertificateChangeTypeAdded,
	OCCertificateChangeTypeRemoved
};

@interface OCCertificateDetailsViewNode : NSObject

@property(strong,nullable) NSString *certificateKey;
@property(strong,nullable) OCCertificateDetailUniqueID uniqueKey;

@property(assign) OCCertificateChangeType changeType;

@property(strong,nullable) NSString *title;

@property(strong,nullable) NSString *value;
@property(strong,nullable) NSString *previousValue;

@property(strong,nullable) OCCertificate *certificate;
@property(strong,nullable) OCCertificate *previousCertificate;

@property(strong,nullable) UIColor *valueColor;

@property(strong,nullable) NSMutableArray *children;
 
@property(readonly,nonatomic) BOOL useFixedWidthFont;

#pragma mark - Parsing for presentation
+ (nullable NSArray <OCCertificateDetailsViewNode *> *)certificateDetailsViewNodesForCertificate:(OCCertificate *)certificate differencesFrom:(nullable OCCertificate *)previousCertificate withValidationCompletionHandler:(void(^)(NSArray <OCCertificateDetailsViewNode *> *))validationCompletionHandler;

#pragma mark - Attributed string
+ (NSAttributedString *)attributedStringWithCertificateDetails:(NSArray <OCCertificateDetailsViewNode *> *)certificateDetails colors:(nullable NSDictionary<OCCertificateDetailsColor, UIColor *> *)colors;

@end

extern OCCertificateDetailsColor OCCertificateDetailsColorSectionHeader;
extern OCCertificateDetailsColor OCCertificateDetailsColorLineTitle;
extern OCCertificateDetailsColor OCCertificateDetailsColorLineValue;

NS_ASSUME_NONNULL_END
