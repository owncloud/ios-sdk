//
//  OCCertificate+OpenSSL.h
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

#import "OCCertificateDetailsViewNode.h"

typedef NSString* OCCertificateMetadataKey NS_TYPED_ENUM;

NS_ASSUME_NONNULL_BEGIN

@interface OCCertificate (OpenSSL)

- (nullable NSDictionary<OCCertificateMetadataKey, id> *)metaDataWithError:(NSError **)error;

- (void)certificateDetailsViewNodesComparedTo:(nullable OCCertificate *)previousCertificate withValidationCompletionHandler:(void(^)(NSArray <OCCertificateDetailsViewNode *> *))validationCompletionHandler;

@end

extern OCCertificateMetadataKey OCCertificateMetadataSubjectKey;
extern OCCertificateMetadataKey OCCertificateMetadataIssuerKey;

extern OCCertificateMetadataKey OCCertificateMetadataCommonNameKey;
extern OCCertificateMetadataKey OCCertificateMetadataCountryNameKey;
extern OCCertificateMetadataKey OCCertificateMetadataLocalityNameKey;
extern OCCertificateMetadataKey OCCertificateMetadataStateOrProvinceNameKey;
extern OCCertificateMetadataKey OCCertificateMetadataOrganizationNameKey;
extern OCCertificateMetadataKey OCCertificateMetadataOrganizationUnitNameKey;
extern OCCertificateMetadataKey OCCertificateMetadataJurisdictionCountryNameKey;
extern OCCertificateMetadataKey OCCertificateMetadataJurisdictionLocalityNameKey;
extern OCCertificateMetadataKey OCCertificateMetadataJurisdictionStateOrProvinceNameKey;
extern OCCertificateMetadataKey OCCertificateMetadataBusinessCategoryKey;

extern OCCertificateMetadataKey OCCertificateMetadataVersionKey;
extern OCCertificateMetadataKey OCCertificateMetadataSerialNumberKey;
extern OCCertificateMetadataKey OCCertificateMetadataSignatureAlgorithmKey;

extern OCCertificateMetadataKey OCCertificateMetadataPublicKeyKey;

extern OCCertificateMetadataKey OCCertificateMetadataValidFromKey;
extern OCCertificateMetadataKey OCCertificateMetadataValidUntilKey;

extern OCCertificateMetadataKey OCCertificateMetadataKeySizeInBitsKey;
extern OCCertificateMetadataKey OCCertificateMetadataKeyExponentKey;
extern OCCertificateMetadataKey OCCertificateMetadataKeyBytesKey;
extern OCCertificateMetadataKey OCCertificateMetadataKeyInformationKey;

extern OCCertificateMetadataKey OCCertificateMetadataExtensionsKey;
extern OCCertificateMetadataKey OCCertificateMetadataExtensionIdentifierKey;
extern OCCertificateMetadataKey OCCertificateMetadataExtensionNameKey;
extern OCCertificateMetadataKey OCCertificateMetadataExtensionDescriptionKey;

NS_ASSUME_NONNULL_END
