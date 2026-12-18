//
//  OCCertificateStoreRecord.h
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

NS_ASSUME_NONNULL_BEGIN

@interface OCCertificateStoreRecord : NSObject <NSSecureCoding>

@property(strong,readonly) NSString *hostname; //!< Hostname this certificate is used for
@property(strong,readonly) NSDate *lastModifiedDate; //!< Date the certificate stored in this record was last modified.
@property(strong,readonly) OCCertificate *certificate;

- (instancetype)initWithCertificate:(OCCertificate *)certificate forHostname:(NSString *)hostname;
- (instancetype)initWithCertificate:(OCCertificate *)certificate forHostname:(NSString *)hostname lastModifiedDate:(NSDate *)lastModifiedDate;

@end

NS_ASSUME_NONNULL_END
