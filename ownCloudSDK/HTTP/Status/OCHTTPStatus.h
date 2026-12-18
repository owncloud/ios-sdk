//
//  OCHTTPStatus.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 28.02.18.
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

typedef NS_ENUM(NSUInteger, OCHTTPStatusCode)
{
	// Informational (1xx)
	OCHTTPStatusCodeCONTINUE = 100,

	// Success (2xx)
	OCHTTPStatusCodeOK = 200,
	OCHTTPStatusCodeCREATED = 201,
	OCHTTPStatusCodeNO_CONTENT = 204,
	OCHTTPStatusCodePARTIAL_CONTENT = 206,
	OCHTTPStatusCodeMULTI_STATUS = 207,

	// Redirection (3xx)
	OCHTTPStatusCodeMOVED_PERMANENTLY = 301,
	OCHTTPStatusCodeMOVED_TEMPORARILY = 302,
	OCHTTPStatusCodeNOT_MODIFIED = 304,
	OCHTTPStatusCodeTEMPORARY_REDIRECT = 307,
	OCHTTPStatusCodePERMANENT_REDIRECT = 308,

	// Client Error (4xx)
	OCHTTPStatusCodeBAD_REQUEST = 400,
	OCHTTPStatusCodeUNAUTHORIZED = 401,
	OCHTTPStatusCodeFORBIDDEN = 403,
	OCHTTPStatusCodeNOT_FOUND = 404,
	OCHTTPStatusCodeMETHOD_NOT_ALLOWED = 405,
	OCHTTPStatusCodeCONFLICT = 409,
	OCHTTPStatusCodePRECONDITION_FAILED = 412,
	OCHTTPStatusCodePAYLOAD_TOO_LARGE = 413,
	OCHTTPStatusCodeLOCKED = 423,
	OCHTTPStatusCodeTOO_EARLY = 425,

	// Server Error (5xx)
	OCHTTPStatusCodeINTERNAL_SERVER_ERROR = 500,
	OCHTTPStatusCodeNOT_IMPLEMENTED = 501,
	OCHTTPStatusCodeBAD_GATEWAY = 502,
	OCHTTPStatusCodeSERVICE_UNAVAILABLE = 503,
	OCHTTPStatusCodeINSUFFICIENT_STORAGE = 507
};

typedef NSNumber* OCHTTPStatusCodeNumber;

NS_ASSUME_NONNULL_BEGIN

@interface OCHTTPStatus : NSObject <NSCopying, NSSecureCoding>
{
	OCHTTPStatusCode _code;
}

@property(assign) OCHTTPStatusCode code;

@property(readonly,nonatomic) BOOL isSuccess;
@property(readonly,nonatomic) BOOL isRedirection;
@property(readonly,nonatomic) BOOL isError;

@property(readonly,nonatomic,strong) NSString *name;

+ (instancetype)HTTPStatusWithCode:(OCHTTPStatusCode)code;
- (instancetype)initWithCode:(OCHTTPStatusCode)code;

- (NSError *)error;
- (NSError *)errorWithURL:(NSURL *)url;
- (NSError *)errorWithDescription:(NSString *)description;
- (NSError *)errorWithResponse:(NSHTTPURLResponse *)response;

@end

extern NSErrorDomain OCHTTPStatusErrorDomain;

NS_ASSUME_NONNULL_END

#define IsHTTPErrorWithStatus(error,status) ([error.domain isEqual:OCHTTPStatusErrorDomain] && (error.code==status))
