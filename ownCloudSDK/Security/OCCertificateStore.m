//
//  OCCertificateStore.m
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

#import "OCCertificateStore.h"
#import "OCCertificateStoreRecord.h"

@implementation OCCertificateStore
{
	NSMutableDictionary<NSString *, OCCertificateStoreRecord *> *_recordsByHostname;
}

- (instancetype)init
{
	if ((self = [super init]) != nil)
	{
		_recordsByHostname = [NSMutableDictionary new];
	}

	return (self);
}

- (instancetype)initWithMigrationOfCertificate:(OCCertificate *)certificate forHostname:(NSString *)hostname lastModifiedDate:(NSDate *)lastModifiedDate
{
	if ((self = [self init]) != nil)
	{
		if (hostname != nil)
		{
			_recordsByHostname[hostname] = [[OCCertificateStoreRecord alloc] initWithCertificate:certificate forHostname:hostname lastModifiedDate:lastModifiedDate];
		}
	}

	return (self);
}

#pragma mark - Store & retrieve certificates
- (void)storeCertificate:(OCCertificate *)certificate forHostname:(NSString *)hostname
{
	if ((hostname != nil) && (hostname.length > 0))
	{
		@synchronized(_recordsByHostname)
		{
			_recordsByHostname[hostname] = [[OCCertificateStoreRecord alloc] initWithCertificate:certificate forHostname:hostname];
		}
	}
}

- (nullable OCCertificate *)certificateForHostname:(NSString *)hostname lastModified:(NSDate * _Nullable * _Nullable)outLastModified
{
	OCCertificateStoreRecord *record = nil;

	if ((hostname != nil) && (hostname.length > 0))
	{
		@synchronized(_recordsByHostname)
		{
			record = _recordsByHostname[hostname];
		}
	}

	return (record.certificate);
}

- (NSArray<NSString *> *)hostnamesForCertificate:(OCCertificate *)certificate
{
	NSMutableSet<NSString *> *hostnames = [NSMutableSet new];

	@synchronized(_recordsByHostname) {
		[_recordsByHostname enumerateKeysAndObjectsUsingBlock:^(NSString * _Nonnull hostname, OCCertificateStoreRecord * _Nonnull record, BOOL * _Nonnull stop) {
			if ([record.certificate isEqual:certificate])
			{
				[hostnames addObject:record.hostname];
			}
		}];
	}

	return ((hostnames.count > 0) ? hostnames.allObjects : nil);
}

- (NSArray<OCCertificateStoreRecord *> *)allRecords
{
	@synchronized(_recordsByHostname)
	{
		return (_recordsByHostname.allValues);
	}
}

#pragma mark - Remove certificates
- (BOOL)removeCertificateForHostname:(NSString *)hostname
{
	if ((hostname != nil) && (hostname.length > 0))
	{
		@synchronized(_recordsByHostname)
		{
			if (_recordsByHostname[hostname] != nil)
			{
				_recordsByHostname[hostname] = nil;
				return (YES);
			}
		}
	}

	return (NO);
}

- (void)removeAllCertificates
{
	@synchronized(_recordsByHostname)
	{
		[_recordsByHostname removeAllObjects];
	}
}

#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (void)encodeWithCoder:(nonnull NSCoder *)coder
{
	[coder encodeObject:_recordsByHostname forKey:@"recordsByHostname"];
}

- (nullable instancetype)initWithCoder:(nonnull NSCoder *)coder
{
	if ((self = [self init]) != nil)
	{
		_recordsByHostname = [coder decodeObjectOfClasses:[NSSet setWithObjects:OCCertificateStoreRecord.class, NSDictionary.class, nil] forKey:@"recordsByHostname"];
	}

	return (self);
}

@end
