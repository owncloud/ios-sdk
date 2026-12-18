//
//  ViewController.m
//  Ocean
//
//  Created by Felix Schwarz on 16.02.18.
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

#import "ViewController.h"
#import <ownCloudSDK/ownCloudSDK.h>
#import <ownCloudUI/ownCloudUI.h>

@interface ViewController ()
{
	OCBookmark *bookmark;
	OCConnection *connection;
}

@end

@implementation ViewController

- (IBAction)connectAndGetInfo:(id)sender
{
	if ((bookmark = [OCBookmark bookmarkForURL:[NSURL URLWithString:self.serverURLField.text]]) != nil)
	{
		if ((connection = [[OCConnection alloc] initWithBookmark:bookmark]) != nil)
		{
			[connection generateAuthenticationDataWithMethod:OCAuthenticationMethodIdentifierOpenIDConnect options:@{ OCAuthenticationMethodPresentingViewControllerKey : self } completionHandler:^(NSError *error, OCAuthenticationMethodIdentifier authenticationMethodIdentifier, NSData *authenticationData) {
				[self appendLog:[NSString stringWithFormat:@"## generateAuthenticationDataWithMethod response:\nError: %@\nMethod: %@\nData: %@", error, authenticationMethodIdentifier, authenticationData]];

				[self appendLog:[NSString stringWithFormat:@"## User: %@", [[OCAuthenticationMethod registeredAuthenticationMethodForIdentifier:authenticationMethodIdentifier] userNameFromAuthenticationData:authenticationData]]];
				
				if (error == nil)
				{
					self->bookmark.authenticationMethodIdentifier = authenticationMethodIdentifier;
					self->bookmark.authenticationData = authenticationData;

					// Request resource
					[self->connection retrieveCapabilitiesWithCompletionHandler:^(NSError * _Nullable error, OCCapabilities * _Nullable capabilities) {
						[self appendLog:[NSString stringWithFormat:@"Capabilities: %@", capabilities.rawJSON]];
					}];
				}
			}];
		}
	}
}

- (IBAction)showCertificate:(id)sender
{
	if ((bookmark = [OCBookmark bookmarkForURL:[NSURL URLWithString:self.serverURLField.text]]) != nil)
	{
		OCConnection *connection = [[OCConnection alloc] initWithBookmark:bookmark];
		OCHTTPRequest *request = [OCHTTPRequest requestWithURL:connection.bookmark.url];

		request.forceCertificateDecisionDelegation = YES;
		request.ephermalRequestCertificateProceedHandler = ^(OCHTTPRequest *request, OCCertificate *certificate, OCCertificateValidationResult validationResult, NSError *certificateValidationError, OCConnectionCertificateProceedHandler proceedHandler) {

			[[NSOperationQueue mainQueue] addOperationWithBlock:^{
				[self presentViewController:[[UINavigationController alloc] initWithRootViewController:[[OCCertificateViewController alloc] initWithCertificate:certificate compareCertificate:nil]] animated:YES completion:nil];

				[OCCertificateDetailsViewNode certificateDetailsViewNodesForCertificate:certificate differencesFrom:nil withValidationCompletionHandler:^(NSArray<OCCertificateDetailsViewNode *> *detailsViewNodes) {

					[[NSOperationQueue mainQueue] addOperationWithBlock:^{
						NSError *parseError;
						NSMutableAttributedString *attributedString;

						attributedString = [[NSMutableAttributedString alloc] initWithAttributedString:[OCCertificateDetailsViewNode attributedStringWithCertificateDetails:detailsViewNodes colors:nil]];

						[attributedString appendAttributedString:[[NSAttributedString alloc] initWithString:[NSString stringWithFormat:@"\n\n------\nCertificate metadata:\n%@\nError: %@", [certificate metaDataWithError:&parseError], parseError]]];

						self->_logTextView.attributedText = attributedString;
					}];
				}];
			}];

			proceedHandler(YES, nil);
		};

		[connection sendSynchronousRequest:request];
	}
}

- (void)appendLog:(NSString *)appendToLogString
{
	dispatch_async(dispatch_get_main_queue(), ^{
		self->_logTextView.text = [self->_logTextView.text stringByAppendingFormat:@"\n%@ ---------------------------------\n%@", [NSDate date], appendToLogString];
		[self->_logTextView scrollRangeToVisible:NSMakeRange(self->_logTextView.text.length-1, 1)];
	});
}

@end
