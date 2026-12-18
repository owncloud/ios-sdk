//
//  OCSyncAction+Diagnostic.m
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

#import "OCSyncAction+Diagnostic.h"

@implementation OCSyncAction (Diagnostic)

- (NSArray<OCDiagnosticNode *> *)diagnosticNodesWithContext:(OCDiagnosticContext *)context
{
	return (@[
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Class",nil) content:NSStringFromClass(self.class)],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Identifier",nil) content:self.identifier],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Localized Description",nil) content:self.localizedDescription],
		[OCDiagnosticNode withLabel:OCLocalizedString(@"Item",nil) content:self.localItem.description]
	]);
}

@end
