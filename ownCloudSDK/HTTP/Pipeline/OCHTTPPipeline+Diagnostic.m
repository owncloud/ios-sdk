//
//  OCHTTPPipeline+Diagnostic.m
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

#import "OCHTTPPipeline+Diagnostic.h"
#import "OCHTTPPipelineTask+Diagnostic.h"
#import "OCMacros.h"

@implementation OCHTTPPipeline (Diagnostic)

- (NSArray<OCDiagnosticNode *> *)diagnosticNodesWithContext:(OCDiagnosticContext *)context
{
	NSMutableArray<OCDiagnosticNode *> *diagnosticNodes = [NSMutableArray new];
	__weak OCHTTPPipeline *weakSelf = self;

	[diagnosticNodes addObject:[OCDiagnosticNode withLabel:@"Schedule requests" action:^(OCDiagnosticContext * _Nullable context) {
		[weakSelf setPipelineNeedsScheduling];
	}]];

	OCSyncExec(pipelineRun, {
		[self queueBlock:^{
			[self.backend enumerateTasksForPipeline:self enumerator:^(OCHTTPPipelineTask *task, BOOL *stop) {
				NSArray<OCDiagnosticNode *> *taskNodes;

				if ((taskNodes = [task diagnosticNodesWithContext:context]) != nil)
				{
					OCDiagnosticNode *taskNode;

					if ((taskNode = [OCDiagnosticNode withLabel:[NSString stringWithFormat:@"HTTP Task %@", task.taskID] children:taskNodes]) != nil)
					{
						[diagnosticNodes addObject:taskNode];
					}
				}
			}];

			OCSyncExecDone(pipelineRun);
		} withBusy:YES];
	});

	return (diagnosticNodes);
}

@end
