//
//  OCLocale.h
//  OCLocale
//
//  Created by Felix Schwarz on 16.10.21.
//  Copyright © 2021 ownCloud GmbH. All rights reserved.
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
#import "OCLocaleFilter.h"
#import "OCLocaleFilterVariables.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCLocale : NSObject

@property(readonly,class,nonatomic) OCLocale *sharedLocale;
@property(readonly,nonatomic,strong) NSArray<OCLocaleFilter *> *filters;

- (void)addFilter:(OCLocaleFilter *)filter;
- (void)removeFilter:(OCLocaleFilter *)filter;

- (NSString *)localizeString:(NSString *)string bundle:(nullable NSBundle *)bundle table:(nullable NSString *)table options:(nullable OCLocaleOptions)options;

+ (NSString *)localizeString:(NSString *)string;
+ (NSString *)localizeString:(NSString *)string options:(nullable OCLocaleOptions)options;
+ (NSString *)localizeString:(NSString *)string table:(NSString *)table;
+ (NSString *)localizeString:(NSString *)string bundle:(NSBundle *)bundle;
+ (NSString *)localizeString:(NSString *)string bundleOfClass:(Class)class;
+ (NSString *)localizeString:(NSString *)string bundleOfClass:(Class)class options:(nullable OCLocaleOptions)options;
+ (NSString *)localizeString:(NSString *)string bundleOfClass:(Class)class table:(NSString *)table;
+ (NSString *)localizeString:(NSString *)string bundleOfClass:(Class)class table:(NSString *)table options:(nullable OCLocaleOptions)options;

@end

// Export OCLocalized* symbols for use in (Swift) app - make sure it doesn't override the SDK-specific OCLocalizedString
static inline NSString *OCLocalizedString(NSString *key, NSString * _Nullable _) {
    return [OCLocale localizeString:key];
}

static inline NSString *OCLocalizedFormat(NSString *string, OCLocaleOptions _Nullable variables) {
    return [OCLocale localizeString: string options: @{ OCLocaleOptionKeyVariables : variables }];
}

// Override for (SDK) ObjC code, so the localization strings for that are used (macros are not visibleto Swift code)
#define OCLocalizedString(key,comment) [OCLocale localizeString:key bundleOfClass:[self class]]
#define OCLocalizedViaLocalizationBundle(key) [OCLocale localizeString:key bundle:localizationBundle]
#define OCLocalizedFormat(key,variables) [OCLocale localizeString:key bundleOfClass:[self class] options:@{ OCLocaleOptionKeyVariables : variables }]

#define OCLocalized(key) OCLocalizedString(key,nil)

NS_ASSUME_NONNULL_END
