//
//  OCHTTPResponse.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 06.02.19.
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

#import <Foundation/Foundation.h>
#import "OCHTTPTypes.h"
#import "OCCertificate.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCHTTPResponse : NSObject <NSSecureCoding>
{
	NSMutableData *_bodyData;
	NSURL *_bodyDataTemporaryFile;

	NSData *_mappedBodyData;
}

@property(strong) OCHTTPRequestID requestID;			//!< The OCHTTPRequestID this is the response to

@property(strong,nullable) OCAuthenticationDataID authenticationDataID;	//!< The ID of the authentication data that was used to authorize the request to which this is the response.

@property(strong,nullable) NSDate *date; 			//!< The date this response was initially created (typically identical to the date the response was received)

@property(strong,nullable) OCCertificate *certificate;		//!< The certificate served by the server
@property(assign) OCCertificateValidationResult certificateValidationResult; //!< The result of the validation of the certificate (if any). OCCertificateValidationResultNone if no validation has been performed yet.
@property(strong,nullable) NSError *certificateValidationError; //!< Any error that occured during validation of the certificate (if any).

@property(strong,nullable) OCHTTPStatus *status;		//!< The HTTP status returned by the server
@property(strong,nullable) OCHTTPStaticHeaderFields headerFields;//!< All HTTP header fields

@property(strong,nullable,nonatomic) NSHTTPURLResponse *httpURLResponse; //!< The NSHTTPURLResponse returned by the server. If set, is used to populate httpStatus and allHTTPHeaderFields.

@property(strong,nullable) NSURL *bodyURL;			//!< If non-nil, the URL at which the contents of the body is stored
@property(assign) BOOL bodyURLIsTemporary;			//!< Indicating whether the file stored as bodyURL is a temporary file. If you want to keep such a file around, you need to move it from bodyURL to a different location.

@property(strong,nullable,nonatomic) NSData *bodyData;			//!< If non-nil, the received data of the body. If .bodyURL is provided, maps the file into memory via -[NSData initWithContentsOfFile:bodyURL options:NSDataReadingMappedIfSafe|NSDataReadingUncached]

@property(readonly,strong,nonatomic,nullable) NSURL *redirectURL; //!< Convenience accessor for the URL contained in the response's Location header field

@property(strong,nullable) NSError *error;
@property(strong,nullable) NSError *httpError;

#pragma mark - Init
+ (instancetype)responseWithRequest:(OCHTTPRequest *)request HTTPError:(nullable NSError *)error; //!< Creates a OCHTTPResponse from a OCHTTPRequest. The HTTP error (usually networking/queue errors) is optional.

- (instancetype)initWithRequest:(OCHTTPRequest *)request HTTPError:(nullable NSError *)error; //!< Creates a OCHTTPResponse from a OCHTTPRequest. The HTTP error (usually networking/queue errors) is optional.

#pragma mark - Data receipt
- (void)appendDataToResponseBody:(NSData *)appendResponseBodyData; /* temporaryFileURL:(nullable NSURL *)temporaryFileURL; //!< Creates an internal buffer and adds the provided data. If the size passes 50 KB and temporaryFileURL is provided, moves the data to disk into temporaryFileURL; */

#pragma mark - Convenience accessors
- (nullable NSURL *)redirectURL; //!< URL contained in the response's Location header field
- (nullable NSString *)contentType; //!< Content-Type (stripped of charset and other parameters)

#pragma mark - Convenience body conversions
- (NSStringEncoding)bodyStringEncoding; //!< Returns the body's string encoding - or ISO-8859-1 (Latin1) if none was found
- (NSStringEncoding)bodyStringEncodingWithFallback:(NSStringEncoding)fallbackEncoding; //!< Returns the body's string encoding - or fallbackEncoding if none was found

- (nullable NSString *)bodyAsString; //!< Returns the response body as a string formatted using the text encoding provided by the server. If no text encoding is provided, ISO-8859-1 is used.
- (nullable NSString *)bodyAsStringWithFallbackEncoding:(NSStringEncoding)fallbackEncoding; //!< Returns the response body as a string formatted using the text encoding provided by the server. If no text encoding is provided, fallbackEncoding is used.

- (nullable NSDictionary *)bodyConvertedDictionaryFromJSONWithError:(NSError * _Nullable *)outError; //!< Returns the response body as dictionary as converted by the JSON deserializer
- (nullable NSArray *)bodyConvertedArrayFromJSONWithError:(NSError * _Nullable *)error; //!< Returns the response body as array as converted by the JSON deserializer
- (nullable id)bodyConvertedFromJSONWithError:(NSError * _Nullable *)outError; //!< Returns the response body as either dictionary or array as converted by the JSON deserializer


- (NSString *)responseDescriptionPrefixed:(BOOL)prefixed;

@end

NS_ASSUME_NONNULL_END
