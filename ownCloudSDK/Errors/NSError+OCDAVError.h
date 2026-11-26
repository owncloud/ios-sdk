//
//  NSError+OCDAVError.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 05.12.18.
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

#import <Foundation/Foundation.h>
#import "OCXMLParser.h"

NS_ASSUME_NONNULL_BEGIN

typedef NSString* OCDAVExceptionName;

typedef NS_ENUM(NSInteger, OCDAVError)
{
	OCDAVErrorNone = -1,

	OCDAVErrorUnknown,

	// Exceptions
	OCDAVErrorNotFound,
	OCDAVErrorServiceUnavailable,	//!< ownCloud server is in maintenance mode

	// Headers
	OCDAVErrorItemDoesNotExist
};

@interface NSError (OCDAVError) <OCXMLObjectCreation>

#pragma mark - Convenience accessors
@property(readonly,nonatomic) BOOL isDAVException; //!< Returns YES if the error represents a DAV exception
@property(readonly,nonatomic) OCDAVError davError; //!< Returns the OCDAVError code. Returns OCDAVErrorNone if this error doesn't represent a OCDAVError
@property(readonly,strong,nullable,nonatomic) OCDAVExceptionName davExceptionName;
@property(readonly,strong,nullable,nonatomic) NSString *davExceptionMessage;

@end

extern NSErrorDomain OCDAVErrorDomain;

NS_ASSUME_NONNULL_END
