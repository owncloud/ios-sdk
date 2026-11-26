//
//  OCCertificateStoreRecord.m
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

#import "OCCertificateStoreRecord.h"
#import "OCMacros.h"

@implementation OCCertificateStoreRecord

#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (instancetype)initWithCertificate:(OCCertificate *)certificate forHostname:(NSString *)hostname
{
	return ([self initWithCertificate:certificate forHostname:hostname lastModifiedDate:NSDate.new]);
}

- (instancetype)initWithCertificate:(OCCertificate *)certificate forHostname:(NSString *)hostname lastModifiedDate:(NSDate *)lastModifiedDate;
{
	if ((self = [super init]) != nil)
	{
		_lastModifiedDate = lastModifiedDate;
		_certificate = certificate;
		_hostname = hostname;
	}

	return (self);
}

- (void)encodeWithCoder:(nonnull NSCoder *)coder
{
	[coder encodeObject:_certificate forKey:@"certificate"];
	[coder encodeObject:_hostname forKey:@"hostname"];
	[coder encodeObject:_lastModifiedDate forKey:@"lastModifiedDate"];
}

- (nullable instancetype)initWithCoder:(nonnull NSCoder *)coder
{
	if ((self = [super init]) != nil)
	{
		_certificate = [coder decodeObjectOfClass:OCCertificate.class forKey:@"certificate"];
		_hostname = [coder decodeObjectOfClass:NSString.class forKey:@"hostname"];
		_lastModifiedDate = [coder decodeObjectOfClass:NSDate.class forKey:@"lastModifiedDate"];
	}

	return (self);
}

- (NSString *)description
{
	return ([NSString stringWithFormat:@"<%@: %p%@%@%@>", NSStringFromClass(self.class), self,
		OCExpandVar(hostname),
		OCExpandVar(certificate),
		OCExpandVar(lastModifiedDate)
	]);
}

@end
