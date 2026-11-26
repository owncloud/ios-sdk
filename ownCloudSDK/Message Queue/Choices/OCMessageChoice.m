//
//  OCMessageChoice.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 14.06.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

#import "OCMessageChoice.h"
#import "OCEvent.h"

@implementation OCMessageChoice

+ (instancetype)choiceOfType:(OCIssueChoiceType)type identifier:(OCMessageChoiceIdentifier)identifier label:(NSString *)label metaData:(OCMessageChoiceMetaData)metaData
{
	OCMessageChoice *choice = [self new];

	choice.type = type;
	choice.identifier = identifier;
	choice.label = label;
	choice.metaData = metaData;

	return (choice);
}

#pragma mark - En-/Decoding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (instancetype)initWithCoder:(NSCoder *)decoder
{
	if ((self = [self init]) != nil)
	{
		_type = [decoder decodeIntegerForKey:@"type"];
		_identifier = [decoder decodeObjectOfClass:[NSString class] forKey:@"identifier"];
		_label = [decoder decodeObjectOfClass:[NSString class] forKey:@"label"];
		_metaData = [decoder decodeObjectOfClasses:OCEvent.safeClasses forKey:@"metaData"];
	}

	return (self);
}

- (void)encodeWithCoder:(NSCoder *)coder
{
	[coder encodeInteger:_type forKey:@"type"];
	[coder encodeObject:_identifier forKey:@"identifier"];
	[coder encodeObject:_label forKey:@"label"];
	[coder encodeObject:_metaData forKey:@"metaData"];
}

@end

OCMessageChoiceIdentifier OCMessageChoiceIdentifierOK = @"_ok"; // Careful: this is also used for OCSyncIssueChoiceIdentifierOK
OCMessageChoiceIdentifier OCMessageChoiceIdentifierRetry = @"_retry"; // Careful: this is also used for OCMessageChoiceIdentifierRetry
OCMessageChoiceIdentifier OCMessageChoiceIdentifierCancel = @"_cancel"; // Careful: this is also used for OCMessageChoiceIdentifierCancel
