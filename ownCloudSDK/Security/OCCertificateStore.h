//
//  OCCertificateStore.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 08.12.22.
//  Copyright © 2022 ownCloud GmbH. All rights reserved.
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
#import "OCCertificate.h"
#import "OCCertificateStoreRecord.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCCertificateStore : NSObject <NSSecureCoding>

- (instancetype)initWithMigrationOfCertificate:(OCCertificate *)certificate forHostname:(NSString *)hostname lastModifiedDate:(NSDate *)lastModifiedDate; //!< Convenience initializer for migration from bookmarks without certificate store

#pragma mark - Store & retrieve certificates
- (void)storeCertificate:(OCCertificate *)certificate forHostname:(NSString *)hostname; //!< Stores the provided certificate for the provided hostname
- (nullable OCCertificate *)certificateForHostname:(nullable NSString *)hostname lastModified:(NSDate * _Nullable * _Nullable)outLastModified; //!< Returns the certificate and last modified date for the provided hostname

- (nullable NSArray<NSString *> *)hostnamesForCertificate:(OCCertificate *)certificate; //!< Returns all host names (or nil) for which the provided certificate is stored

@property(readonly,nonatomic,strong) NSArray<OCCertificateStoreRecord *> *allRecords; //!< Returns the contents of the certificate store

#pragma mark - Remove certificates
- (BOOL)removeCertificateForHostname:(NSString *)hostname; //!< Returns YES if a certificate for the provided hostname was removed
- (void)removeAllCertificates; //!< Removes all certificates from the store

@end

NS_ASSUME_NONNULL_END
