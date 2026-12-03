//
//  NSString+CamelCase.m
//  ocapigen
//
//  Created by Felix Schwarz on 28.11.24.
//  Copyright © 2024 ownCloud GmbH. All rights reserved.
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

#import "NSString+GeneratorTools.h"

@implementation NSString (CamelCase)

- (NSString *)withCapitalizedFirstChar
{
	if (self.length > 0) {
		return ([[[self substringToIndex:1] uppercaseString] stringByAppendingString:[self substringFromIndex:1]]);
	}

	return (self);
}

- (nullable NSArray<NSString *> *)valuesFromArrayString
{
	NSString *elementsString = [self stringByTrimmingCharactersInSet:[NSCharacterSet characterSetWithCharactersInString:@"[] "]];
	NSArray<NSString *> *rawValues = [elementsString componentsSeparatedByString:@","];
	NSMutableArray<NSString *> *values = [NSMutableArray new];

	for (NSString *rawEnumValue in rawValues) {
		NSString *enumValue = [rawEnumValue stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
		[values addObject:enumValue];
	}
	return (values);
}

@end
