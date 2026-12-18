//
//  OCCodeFile.h
//  ocapigen
//
//  Created by Felix Schwarz on 27.01.22.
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

#import <Foundation/Foundation.h>
#import "OCCodeFileSegment.h"
#import "OCCodeGenerator.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCCodeFile : NSObject

@property(weak,nullable) OCCodeGenerator *generator;

@property(strong) NSURL *url;
@property(strong) NSMutableArray<OCCodeFileSegment *> *segments;

- (instancetype)initWithURL:(NSURL *)url generator:(OCCodeGenerator *)generator;

- (OCCodeFileSegment *)segmentForName:(OCCodeFileSegmentName)name;
- (OCCodeFileSegment *)segmentForName:(OCCodeFileSegmentName)name after:(nullable OCCodeFileSegment *)afterSegment;

- (void)read;
- (NSString *)composedFileContents;
- (nullable NSError *)write;

@end

NS_ASSUME_NONNULL_END
