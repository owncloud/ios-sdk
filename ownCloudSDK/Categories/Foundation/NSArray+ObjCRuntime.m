//
//  NSArray+ObjCRuntime.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 30.10.20.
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

#import "NSArray+ObjCRuntime.h"
#import <objc/runtime.h>

@implementation NSArray (OCObjCRuntime)

+ (NSArray<Class> *)classesImplementing:(Protocol *)protocol
{
	return ([self classesMatching:^BOOL(__unsafe_unretained Class inspectClass){

		if (class_getClassMethod(inspectClass, @selector(conformsToProtocol:)) != NULL)
		{
			return (class_conformsToProtocol(inspectClass, protocol));
		}

		return (NO);
	}]);
}

+ (NSArray<Class> *)classesMatching:(BOOL(^)(Class class))classMatcher
{
	NSMutableArray<Class> *matchingClasses = [NSMutableArray new];
	int classCount;

	if ((classCount = objc_getClassList(NULL, 0)) > 0)
	{
		Class *classList;

		if ((classList = (Class *)calloc(classCount, sizeof(Class))) != NULL)
		{
			classCount = objc_getClassList(classList, classCount);

			for (int i=0; i<classCount; i++)
			{
				Class inspectClass = classList[i];

				if (classMatcher(inspectClass))
				{
					[matchingClasses addObject:inspectClass];
				}
			}

			free(classList);
		}
	}

	return (matchingClasses);
}

@end
