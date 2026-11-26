//
//  OCSyncIssueChoice.m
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

#import "OCSyncIssueChoice.h"
#import "OCMacros.h"
#import "OCEvent.h"

@implementation OCSyncIssueChoice

@dynamic identifier;

+ (instancetype)choiceOfType:(OCIssueChoiceType)type impact:(OCSyncIssueChoiceImpact)impact identifier:(OCSyncIssueChoiceIdentifier)identifier label:(NSString *)label metaData:(NSDictionary<NSString*, id> *)metaData
{
	OCSyncIssueChoice *choice = [self choiceOfType:type identifier:identifier label:label metaData:metaData];

	choice.impact = impact;

	return (choice);
}

+ (instancetype)okChoice
{
	return ([self choiceOfType:OCIssueChoiceTypeRegular impact:OCSyncIssueChoiceImpactNonDestructive identifier:OCSyncIssueChoiceIdentifierOK label:OCLocalizedString(@"OK",nil) metaData:nil]);
}

+ (instancetype)retryChoice
{
	return ([self choiceOfType:OCIssueChoiceTypeDefault impact:OCSyncIssueChoiceImpactNonDestructive identifier:OCSyncIssueChoiceIdentifierRetry label:OCLocalizedString(@"Retry",nil) metaData:nil]);
}

+ (instancetype)cancelChoiceWithImpact:(OCSyncIssueChoiceImpact)impact
{
	return ([self choiceOfType:OCIssueChoiceTypeCancel impact:impact identifier:OCSyncIssueChoiceIdentifierCancel label:OCLocalizedString(@"Cancel",nil) metaData:nil]);
}

- (instancetype)withAutoChoiceForError:(NSError *)error
{
	_autoChoiceForError = error;

	return (self);
}

#pragma mark - En-/Decoding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (instancetype)initWithCoder:(NSCoder *)decoder
{
	if ((self = [super initWithCoder:decoder]) != nil)
	{
		_impact = [decoder decodeIntegerForKey:@"impact"];
		_autoChoiceForError = [decoder decodeObjectOfClasses:OCEvent.safeClasses forKey:@"autoChoiceForError"];
	}

	return (self);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
	[super encodeWithCoder:coder];

	[coder encodeInteger:_impact forKey:@"impact"];
	[coder encodeObject:_autoChoiceForError forKey:@"autoChoiceForError"];
}

#pragma mark - Description
- (NSString *)description
{
	return ([NSString stringWithFormat:@"<%@: %p, identifier: %@, autoChoiceForError: %@, label: %@>", NSStringFromClass(self.class), self, self.identifier, _autoChoiceForError, self.label]);
}

@end

OCSyncIssueChoiceIdentifier OCSyncIssueChoiceIdentifierOK = @"_ok";
OCSyncIssueChoiceIdentifier OCSyncIssueChoiceIdentifierRetry = @"_retry";
OCSyncIssueChoiceIdentifier OCSyncIssueChoiceIdentifierCancel = @"_cancel";
