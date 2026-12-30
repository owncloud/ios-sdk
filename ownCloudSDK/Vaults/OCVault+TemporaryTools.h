//
//  OCVault+TemporaryTools.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 26.02.25.
//  Copyright © 2025 ownCloud GmbH. All rights reserved.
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

#import "OCVault.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^OCVaultTemporaryStorageEraser)(void); //!< Block that, if called, deletes the temporarily allocated filesystem object(s).

@interface OCVault (TemporaryTools)

- (nullable OCVaultTemporaryStorageEraser)createTemporaryUploadContainer:(out NSURL * _Nullable * _Nullable)outURL error:(out NSError * _Nullable * _Nullable)outError; //!< Create a temporary folder in the .temporaryUploadURL of the vault, returning a block to delete it.
- (nullable OCVaultTemporaryStorageEraser)createTemporaryUploadFileFromData:(NSData *)data name:(NSString *)name url:(out NSURL * _Nullable * _Nullable)outURL error:(out NSError * _Nullable * _Nullable)outError; //!< Creates a temporary folder with a temporary file inside, containing the passed data. Returns a block to delete the temporary folder + file.

@end

NS_ASSUME_NONNULL_END
