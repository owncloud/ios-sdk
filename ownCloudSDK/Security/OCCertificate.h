//
//  OCCertificate.h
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
#import <Security/Security.h>

#import "NSData+OCHash.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger, OCCertificateValidationResult)
{
	OCCertificateValidationResultNone,

	// Hard fail
	OCCertificateValidationResultError,
	OCCertificateValidationResultReject,

	// Prompt user
	OCCertificateValidationResultPromptUser,

	// Proceed
	OCCertificateValidationResultPassed,
	OCCertificateValidationResultUserAccepted
} __attribute__((enum_extensibility(closed)));

typedef NSString* OCCertificateAcceptanceReason NS_TYPED_ENUM;

@interface OCCertificate : NSObject <NSSecureCoding>
{
	NSString *_hostName;
	NSString *_commonName;

	NSData *_certificateData;
	SecCertificateRef _certificateRef;
	SecTrustRef _trustRef;

	SecKeyRef _publicKey;
	NSData *_publicKeyData;

	NSDate *_userAcceptedDate;
	OCCertificateAcceptanceReason _userAcceptedReason;
	NSString *_userAcceptedReasonDescription;

	NSData *_sha1FingerPrint;
	NSData *_sha256FingerPrint;

	OCCertificate *_parentCertificate;
}

@property(nullable,strong,readonly) NSString *hostName;	//!< Hostname to validate the certificate against
@property(nullable,strong,readonly) NSString *commonName; //!< Common name of the certificate

@property(nullable,strong,nonatomic) NSData *certificateData;   //!< X.509 representation of the certificate

@property(assign,nonatomic) BOOL userAccepted; //!< Whether a certificate is saved as accepted by the user in +[OCCertificate userAcceptedCertificates] - or not.
@property(nullable,strong,readonly) NSDate *userAcceptedDate; //!< The date the user accepted the OCCertificate.
@property(nullable,strong,readonly) OCCertificateAcceptanceReason userAcceptedReason; //!< Reason for accepting the certificate
@property(nullable,strong,readonly) NSString *userAcceptedReasonDescription; //!< Additional description regarding the reason for accepting the certificate

@property(nullable,strong) OCCertificate *parentCertificate; //!< Parent certificate

#pragma mark - User accepted certificates
@property(nullable,strong,readonly,class,nonatomic) NSArray <OCCertificate *> *userAcceptedCertificates; //!< Collection of all certificates accepted by users.

#pragma mark - Initializers
+ (instancetype)certificateWithCertificateRef:(SecCertificateRef)certificateRef hostName:(nullable NSString *)hostName;
+ (instancetype)certificateWithCertificateData:(NSData *)certificateData hostName:(nullable NSString *)hostName;
+ (instancetype)certificateWithTrustRef:(SecTrustRef)trustRef hostName:(nullable NSString *)hostName;

- (instancetype)initWithCertificateRef:(SecCertificateRef)certificateRef hostName:(nullable NSString *)hostName;
- (instancetype)initWithCertificateData:(NSData *)certificateData hostName:(nullable NSString *)hostName;
- (instancetype)initWithCertificateTrustRef:(SecTrustRef)trustRef hostName:(nullable NSString *)hostName;

#pragma mark - Setters / Getters (CF objects)
- (nullable SecCertificateRef)certificateRef;
- (void)setCertificateRef:(nullable SecCertificateRef)certificateRef;

- (nullable SecTrustRef)trustRef;
- (void)setTrustRef:(nullable SecTrustRef)trustRef;

#pragma mark - Evaluation
- (void)evaluateWithCompletionHandler:(void(^)(OCCertificate *certificate, OCCertificateValidationResult validationResult, NSError *error))completionHandler;

#pragma mark - Public Key
- (nullable SecKeyRef)publicKey;
- (nullable NSData *)publicKeyDataWithError:(NSError **)error; //!< Returns public key embedded in certificate in PKCS#1 format (RSA keys) or ANSI X9.63 format (04 || X || Y [ || K]) (for elliptic curve keys)

#pragma mark - Fingerprints
@property(readonly,retain,nonatomic,nullable) NSData *sha1Fingerprint;
@property(readonly,retain,nonatomic,nullable) NSData *sha256Fingerprint;

#pragma mark - Chain
- (OCCertificate *)rootCertificate; //!< Returns the root certificate from the certificate's chain - or, if it has no chain, the instance itself.
- (NSArray <OCCertificate *> *)chainInReverse:(BOOL)inReverse; //!< Returns the certificate chain, starting with the root certificate (inReverse=YES) or the certificate itself (inReverse=NO).

+ (nullable OCCertificate *)assembleChain:(NSArray <OCCertificate *> *)certificates; //!< Takes an array of certificates and chains them via the parentCertificate, so that the first certificate in the array is the root certificate. Returns the certificate at the end of the chain.

#pragma mark - Comparisons
- (BOOL)hasIdenticalPublicKeyAs:(OCCertificate *)otherCertificate error:(NSError * _Nullable * _Nullable )error; //!< Returns YES if the two certificates share the same public key. Returns any error via the error parameter.

#pragma mark - User-Acceptance
- (void)userAccepted:(BOOL)userAccepted withReason:(nullable OCCertificateAcceptanceReason)reason description:(nullable NSString *)description;

@end

extern NSNotificationName OCCertificateUserAcceptanceDidChangeNotification;

extern OCCertificateAcceptanceReason OCCertificateAcceptanceReasonUserAccepted;
extern OCCertificateAcceptanceReason OCCertificateAcceptanceReasonAutoAccepted;

NS_ASSUME_NONNULL_END
