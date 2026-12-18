//
//  UIImage+OCTools.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 28.04.18.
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

#import <UIKit/UIKit.h>

@interface UIImage (OCTools)

+ (CGSize)sizeThatFits:(CGSize)sourceSize into:(CGSize)maximumSize;

- (UIImage *)scaledImageFittingInSize:(CGSize)maximumSize scale:(CGFloat)scale; //!< Returns a scaled version of the image that fully fits into the provided size, respects aspect ratio and doesn't scale up (if the image is smaller).

- (UIImage *)scaledImageFittingInSize:(CGSize)maximumSize; //!< Like -scaledImageFittingInSize:scale:, but using the scale of the main screen


@end
