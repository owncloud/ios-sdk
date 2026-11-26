//
//  OCWaitConditionAvailableOffline.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 22.07.24.
//  Copyright © 2024 ownCloud GmbH. All rights reserved.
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

#import "OCWaitConditionAvailableOffline.h"
#import "OCSyncAction.h"

@implementation OCWaitConditionAvailableOffline

- (void)evaluateWithOptions:(OCWaitConditionOptions)options completionHandler:(OCWaitConditionEvaluationResultHandler)completionHandler
{
	OCCore *core = options[OCWaitConditionOptionCore];
	OCSyncRecord *syncRecord = options[OCWaitConditionOptionSyncRecord];
	OCItem *item = syncRecord.action.localItem;

	if ((core != nil) && (item != nil))
	{
		OCCoreAvailableOfflineCoverage availableOfflineCoverage;
		availableOfflineCoverage = [core availableOfflinePolicyCoverageOfItem:item]; // Attention: this method only performs a QUICK check based on location, not actual policy conditions, so when Available Offline is implemented for Saved Searches, this must be changed to a precise implementation

		switch (availableOfflineCoverage)
		{
			case OCCoreAvailableOfflineCoverageNone:
				// File not / no longer included in available offline scope
				OCLogDebug(@"AOCheck: Cancelled %@", item.location.string);
				completionHandler(OCWaitConditionStateDeschedule, NO, OCError(OCErrorCancelled));
				return;
			break;

			case OCCoreAvailableOfflineCoverageIndirect:
			case OCCoreAvailableOfflineCoverageDirect:
				// File is included in available offline scope
				OCLogDebug(@"AOCheck: Approved %@", item.location.string);
				completionHandler(OCWaitConditionStateProceed, NO, nil);
				return;
			break;
		}
	}
	else
	{
		// Core and item are the minimum needed to make a decision
		OCLogDebug(@"AOCheck: Failed 1 %@", item.location.string);
		completionHandler(OCWaitConditionStateFail, NO, OCError(OCErrorInsufficientParameters));
		return;
	}

	OCLogDebug(@"AOCheck: Failed 2 %@", item.location.string);
	completionHandler(OCWaitConditionStateFail, NO, OCError(OCErrorInternal)); // Catch-all that should never be hit
}


#pragma mark - Secure Coding
+ (BOOL)supportsSecureCoding
{
	return (YES);
}

- (void)encodeWithCoder:(nonnull NSCoder *)coder
{
	[super encodeWithCoder:coder];
}

- (nullable instancetype)initWithCoder:(nonnull NSCoder *)decoder
{
	return ([super initWithCoder:decoder]);
}

@end
