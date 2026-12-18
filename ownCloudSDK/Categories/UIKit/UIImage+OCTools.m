//
//  UIImage+OCTools.m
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

#import "UIImage+OCTools.h"

@implementation UIImage (OCTools)

+ (CGSize)sizeThatFits:(CGSize)sourceSize into:(CGSize)maximumSize
{
	CGSize fittingSize;

	if ((sourceSize.width==0) || (sourceSize.height==0) || (maximumSize.width==0) || (maximumSize.height==0))
	{
		return (CGSizeZero);
	}

	if (sourceSize.width > sourceSize.height)
	{
		fittingSize.width  = maximumSize.width;
		fittingSize.height = (maximumSize.width * sourceSize.height) / sourceSize.width;

		if (fittingSize.height > maximumSize.height)
		{
			fittingSize.width  = (maximumSize.width * maximumSize.height) / fittingSize.height;
			fittingSize.height = maximumSize.height;
		}
	}
	else
	{
		fittingSize.width  = (maximumSize.height * sourceSize.width) / sourceSize.height;
		fittingSize.height = maximumSize.height;

		if (fittingSize.width > maximumSize.width)
		{
			fittingSize.height = (maximumSize.width * maximumSize.height) / fittingSize.width;
			fittingSize.width  = maximumSize.width;
		}
	}

	return (fittingSize);
}

- (UIImage *)scaledImageFittingInSize:(CGSize)maximumSize scale:(CGFloat)scale
{
	CGSize size = self.size;
	UIImage *scaledImage = nil;

	scale = ((scale==0) ? self.scale : scale);

	if ((size.width < maximumSize.width) && (size.height < maximumSize.height))
	{
		scaledImage = self;
	}
	else
	{
		CGSize scaledSize = [UIImage sizeThatFits:size into:maximumSize];

		if (((size.width * self.scale) == (scaledSize.width * scale)) && ((size.height * self.scale) == (scaledSize.height * scale)))
		{
			scaledImage = self;
		}
		else if ((scaledSize.width!=0) && (scaledSize.height!=0))
		{
			UIGraphicsBeginImageContextWithOptions(scaledSize, NO, ((scale==0) ? self.scale : scale));

			[self drawInRect:CGRectMake(0, 0, scaledSize.width, scaledSize.height)];

			scaledImage = UIGraphicsGetImageFromCurrentImageContext();

			UIGraphicsEndImageContext();
		}
	}

	return (scaledImage);
}

- (UIImage *)scaledImageFittingInSize:(CGSize)maximumSize
{
	return [self scaledImageFittingInSize:maximumSize scale:UIScreen.mainScreen.scale];
}

@end
