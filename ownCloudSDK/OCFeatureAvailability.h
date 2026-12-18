//
//  OCFeatureAvailability.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 02.12.19.
//  Copyright © 2019 ownCloud GmbH. All rights reserved.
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

#ifndef OCFeatureAvailability_h
#define OCFeatureAvailability_h

#import <Foundation/Foundation.h>

#if TARGET_OS_IOS || TARGET_OS_MACCATALYST
	#if TARGET_OS_MACCATALYST
		#define OC_FEATURE_AVAILABLE_FILEPROVIDER 0
	#else
		#define OC_FEATURE_AVAILABLE_FILEPROVIDER 1
	#endif
	#define OC_FEATURE_AVAILABLE_AUTHENTICATION_SESSION 1

	#if TARGET_OS_IOS
	// Commented out due to "ITMS-90809: Deprecated API Usage - New apps that use UIWebView are no longer accepted. Instead, use WKWebView for improved security and reliability"
	// To include UIWebView browser session support, define OC_FEATURE_AVAILABLE_UIWEBVIEW_BROWSER_SESSION via the build settings (preprocessor macros: "OC_FEATURE_AVAILABLE_UIWEBVIEW_BROWSER_SESSION=1")

	// #define OC_FEATURE_AVAILABLE_UIWEBVIEW_BROWSER_SESSION 1
	#endif /* TARGET_OS_IOS */
#else
	#define OC_FEATURE_AVAILABLE_FILEPROVIDER 0
	#define OC_FEATURE_AVAILABLE_UIWEBVIEW_BROWSER_SESSION 0
	#define OC_FEATURE_AVAILABLE_AUTHENTICATION_SESSION 0
#endif /* TARGET_OS_IOS || TARGET_OS_MACCATALYST */

// ownCloud 10 (legacy) support
#define OC_LEGACY_SUPPORT 1

#endif /* OCFeatureAvailability_h */
