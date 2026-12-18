//
//  OCWaitCondition+Diagnostic.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 28.07.20.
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

#import "OCWaitCondition+Diagnostic.h"
#import "OCMacros.h"

@implementation OCWaitCondition (Diagnostic)

- (NSArray<OCDiagnosticNode *> *)diagnosticNodesWithContext:(OCDiagnosticContext *)context
{
	NSArray<OCDiagnosticNode *> *nodes;

	nodes = @[
		[OCDiagnosticNode withLabel:@"Type" content:NSStringFromClass(self.class)],
		[OCDiagnosticNode withLabel:@"UUID" content:self.uuid.UUIDString]
	];

	OCWaitConditionIssue *issueCondition;
	if ((issueCondition = OCTypedCast(self, OCWaitConditionIssue)) != nil)
	{
		nodes = [nodes arrayByAddingObjectsFromArray:@[
			[OCDiagnosticNode withLabel:@"Issue" content:issueCondition.issue.description],
			[OCDiagnosticNode withLabel:@"ProcessSession" content:issueCondition.processSession.description],
			[OCDiagnosticNode withLabel:@"Resolved" content:@(issueCondition.resolved).stringValue]
		]];
	}

	OCWaitConditionMetaDataRefresh *mdRefreshCondition;
	if ((mdRefreshCondition = OCTypedCast(self, OCWaitConditionMetaDataRefresh)) != nil)
	{
		nodes = [nodes arrayByAddingObjectsFromArray:@[
			[OCDiagnosticNode withLabel:@"Item Path" content:mdRefreshCondition.itemLocation.path],
			[OCDiagnosticNode withLabel:@"Item Drive" content:mdRefreshCondition.itemLocation.driveID],
			[OCDiagnosticNode withLabel:@"Item Version" content:mdRefreshCondition.itemVersionIdentifier.description],
			[OCDiagnosticNode withLabel:@"Expiration Date" content:mdRefreshCondition.expirationDate.description]
		]];
	}

	return (nodes);
}

@end
