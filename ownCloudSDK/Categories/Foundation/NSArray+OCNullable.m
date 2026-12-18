//
//  NSArray+OCNullable.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.07.20.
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

#import "NSArray+OCNullable.h"
#import "OCDiagnosticNode.h"
#import "OCMacros.h"

@implementation NSArray (OCNullable)

- (NSArray *)arrayByRemovingNullEntries
{
	Class nullClass = NSNull.class;

	return ([self filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(id  _Nullable evaluatedObject, NSDictionary<NSString *,id> * _Nullable bindings) {
		OCDiagnosticNode *node = OCTypedCast(evaluatedObject, OCDiagnosticNode);

		return (![evaluatedObject isKindOfClass:nullClass] && ((node==nil) || ((node != nil) && !node.isEmpty)));
	}]]);
}

@end
