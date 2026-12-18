//
//  OCCertificateViewController.h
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

@interface OCCertificateViewController : UITableViewController
{
	OCCertificate *_certificate;

	UIColor *_sectionHeaderTextColor;
	UIColor *_lineTitleColor;
	UIColor *_lineValueColor;
}

@property(strong,nonatomic) OCCertificate *certificate; //!< The certificate to parse and present to the user
@property(strong,nonatomic,nullable) OCCertificate *compareCertificate; //!< The certificate to compare against

@property(strong,nonatomic) UIColor *sectionHeaderTextColor;
@property(strong,nonatomic) UIColor *lineTitleColor;
@property(strong,nonatomic) UIColor *lineValueColor;

@property(assign,nonatomic) BOOL showDifferences; //!< Show/hide differences between the certificates

- (instancetype)initWithCertificate:(OCCertificate *)certificate compareCertificate:(nullable OCCertificate *)compareCertificate;

@end

NS_ASSUME_NONNULL_END
