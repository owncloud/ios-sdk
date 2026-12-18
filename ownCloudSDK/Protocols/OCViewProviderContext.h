//
//  OCViewProviderContext.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 17.01.22.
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

/*
	The View Provider Context can be used to pass a set of attributes to a view provider, f.ex. to allow further customization or hooks.
	OCViewProviders may only read but not alter the context, so the contact can be initialized once and then passed to an unlimited number of OCViewProviders, i.e. in a large list.
*/

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NSString* OCViewProviderContextKey NS_TYPED_ENUM;

@interface OCViewProviderContext : NSObject

@property(strong,nullable) NSDictionary<OCViewProviderContextKey,id> *attributes;

- (instancetype)initWithAttributes:(NSDictionary<OCViewProviderContextKey,id> *)attributes;

@end

extern OCViewProviderContextKey OCViewProviderContextKeyContentMode; //!< UIViewContentMode for content arrangement
extern OCViewProviderContextKey OCViewProviderContextKeyUseCircular; //!< BOOL for using a circular masking view or not

NS_ASSUME_NONNULL_END
