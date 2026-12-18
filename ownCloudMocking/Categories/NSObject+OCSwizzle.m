//
//  NSObject+OCSwizzle.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 11.07.18.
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

#import "NSObject+OCSwizzle.h"
#import <objc/runtime.h>

@implementation NSObject (OCSwizzle)

+ (void)exchangeInstanceMethodImplementationOfClass:(Class)origClass selector:(SEL)origSelector withSelector:(SEL)exchangeSelector ofClass:(Class)exchangeClass
{
	Method origMethod, exchangeMethod;

	if (((origMethod = class_getInstanceMethod(origClass, origSelector)) != NULL) &&
	    ((exchangeMethod = class_getInstanceMethod(exchangeClass, exchangeSelector)) != NULL))
	{
		if (class_addMethod(origClass, origSelector, method_getImplementation(exchangeMethod), method_getTypeEncoding(exchangeMethod)))
		{
			class_replaceMethod(origClass, exchangeSelector, method_getImplementation(origMethod), method_getTypeEncoding(origMethod));
		}
		else
		{
			method_exchangeImplementations(origMethod, exchangeMethod);
		}
	}
}

+ (void)exchangeClassMethodImplementationOfClass:(Class)origClass selector:(SEL)origSelector withSelector:(SEL)exchangeSelector ofClass:(Class)exchangeClass
{
	Method origMethod, exchangeMethod;

	if (((origMethod = class_getClassMethod(origClass, origSelector)) != NULL) &&
	    ((exchangeMethod = class_getClassMethod(exchangeClass, exchangeSelector)) != NULL))
	{
		origClass = object_getClass((id)origClass);

		if (class_addMethod(origClass, origSelector, method_getImplementation(exchangeMethod), method_getTypeEncoding(exchangeMethod)))
		{
			class_replaceMethod(origClass, exchangeSelector, method_getImplementation(origMethod), method_getTypeEncoding(origMethod));
		}
		else
		{
			method_exchangeImplementations(origMethod, exchangeMethod);
		}
	}
}

@end
