//
//  NSString+OCFilesystemComponent.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 15.08.26.
//  Copyright © 2026 ownCloud GmbH. All rights reserved.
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

NS_ASSUME_NONNULL_BEGIN

@interface NSString (OCFilesystemComponent)

@property(strong,readonly,nonatomic,class) NSRegularExpression *ocFilesystemCompatibleCharactersRegex;

@property(readonly,nonatomic) BOOL isValidFilesystemCompatibleComponent; //!< Returns whether the string consists only of characters allowed by the rules for FilesystemCompatibleComponents as defined by +ocFilesystemCompatibleCharactersRegex.

/// Encodes a string to a filesystem-compatible path component and indicates whether the encoding was lossy.
/// If it was lossy, the original string must be preserved by another means.
/// - Parameter outIsLossy: if non-NULL, on return contains information on whether the encoding was lossy.
- (nullable NSString *)encodedFilesystemCompatibleComponentIsLossy:(out BOOL * _Nullable)outIsLossy;

/// Decodes a string from a filesystem-compatible path component to the original string and indicates whether
/// a lossy encoding was used. If encoding was lossy, the original string must be restored by another means.
/// - Parameter outIsLossy: if non-NULL, on return contains information on whether the encoding was lossy.
- (nullable NSString *)decodedFilesystemCompatibleComponentIsLossy:(out BOOL * _Nullable)outIsLossy;

@end

NS_ASSUME_NONNULL_END
