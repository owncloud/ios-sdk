//
//  OCItem+OCTypeAlias.h
//  ownCloudApp
//
//  Created by Felix Schwarz on 12.09.22.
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

#import "OCItem.h"
#import "OCTypes.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCItem (MIMETypeAliases)

@property(class, readonly,nonatomic) NSDictionary<OCMIMEType, OCTypeAlias> *mimeTypeToAliasesMap;

+ (nullable OCTypeAlias)typeAliasForMIMEType:(nullable OCMIMEType)mimeType;
+ (NSArray<OCMIMEType> *)mimeTypesMatching:(BOOL(^)(OCMIMEType mimeType, OCTypeAlias alias))matcher;

@property(readonly,nonatomic) OCTypeAlias typeAlias;

@end

extern OCTypeAlias OCTypeAliasMIMEPrefix; //!< If no OCTypeAlias is available for an OCMIMEType, the returned OCTypeAlias is (OCTypeAliasMIMEPrefix + mimeType)

NS_ASSUME_NONNULL_END
