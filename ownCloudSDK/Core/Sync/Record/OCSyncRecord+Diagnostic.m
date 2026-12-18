//
//  OCSyncRecord+Diagnostic.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.07.20.
//  Copyright © 2020 ownCloud GmbH. All rights reserved.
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

#import "OCSyncRecord+Diagnostic.h"
#import "OCProcessManager.h"
#import "OCSyncAction+Diagnostic.h"
#import "OCWaitCondition+Diagnostic.h"

@implementation OCSyncRecord (Diagnostic)

- (NSArray<OCDiagnosticNode *> *)diagnosticNodesWithContext:(OCDiagnosticContext *)context
{
	NSMutableArray<OCDiagnosticNode *> *waitConditionNodes = nil;
	NSMutableArray<OCDiagnosticNode *> *eventNodes = nil;
	NSUInteger idx = 1;

	for (OCWaitCondition *waitCondition in self.waitConditions)
	{
		if (waitConditionNodes == nil)
		{
			waitConditionNodes = [NSMutableArray new];
		}

		[waitConditionNodes addObject:[OCDiagnosticNode withLabel:[NSString stringWithFormat:@"# %lu", (unsigned long)idx] children:[waitCondition diagnosticNodesWithContext:context]]];
		idx++;
	}

	if (context.database != nil)
	{
		NSArray<OCEvent *> *events = [context.database eventsForSyncRecordID:self.recordID];

		idx = 1;

		for (OCEvent *event in events)
		{
			if (eventNodes == nil)
			{
				eventNodes = [NSMutableArray new];
			}

			[eventNodes addObject:[OCDiagnosticNode withLabel:[NSString stringWithFormat:@"# %lu", (unsigned long)idx] content:event.description]];
			idx++;
		}
	}

	return (@[
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Sync Record ID",nil) 		content:_recordID.stringValue],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"State",nil) 				content:@(self.state).stringValue],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"In progress since",nil) 	content:self.inProgressSince.description],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Origin Process",nil)		content:_originProcessSession.description],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Origin Process Valid",nil) 	content:@([OCProcessManager.sharedProcessManager isSessionValid:_originProcessSession usingThoroughChecks:YES]).description],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Timestamp",nil) 		content:self.timestamp.description],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Lane ID",nil) 		content:self.laneID.stringValue],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Local ID",nil) 		content:self.localID],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Action ID",nil) 		content:self.actionIdentifier],

		[OCDiagnosticNode withLabel:OCLocalizedString(@"Process Sync Records",nil) action:^(OCDiagnosticContext * _Nullable context) {
			[context.core setNeedsToProcessSyncRecords];
		}],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Reschedule",nil) action:^(OCDiagnosticContext * _Nullable context) {
			[context.core rescheduleSyncRecord:self withUpdates:nil];
		}],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Deschedule (remove)",nil) action:^(OCDiagnosticContext * _Nullable context) {
			[context.core descheduleSyncRecord:self completeWithError:nil parameter:nil];
		}],

		[OCDiagnosticNode withLabel:OCLocalizedString(@"Action",nil) 			children:[self.action diagnosticNodesWithContext:context]],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Wait Conditions",nil) children:waitConditionNodes],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Events",nil) 			children:eventNodes],
	]);
}

@end
