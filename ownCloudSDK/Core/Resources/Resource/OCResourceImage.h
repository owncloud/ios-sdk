//
//  OCResourceImage.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 21.12.21.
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

#import "OCResource.h"
#import "OCImage.h"
#import "OCItemThumbnail.h"
#import "OCAvatar.h"
#import "OCViewProvider.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCResourceImage : OCResource <OCViewProvider>

@property(assign) CGSize maxPixelSize; //!< Maximum size of the resource in pixels, CGSizeZero otherwise

@property(assign) OCImageFillMode fillMode; //!< Fill mode of the image

@property(strong,nullable,nonatomic) OCImage *image; //!< OCImage representation of image, for caching existing instances - or generated on-the-fly. NOT serialized!
@property(strong,readonly,nullable,nonatomic) OCItemThumbnail *thumbnail; //!< OCItemThumbnail representation of .image - generated on-the-fly. NOT serialized!
@property(strong,readonly,nullable,nonatomic) OCAvatar *avatar; //!< OCAvatar representation of .image - generated on-the-fly. NOT serialized!

// - (void)drawInRect:(CGRect)rect;
// - (UIView *)provideView;

@end

NS_ASSUME_NONNULL_END
