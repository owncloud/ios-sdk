//
//  OCCore+CommandCreateFolder.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 16.06.18.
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

#import "OCCore.h"
#import "OCSyncActionCreateFolder.h"

@implementation OCCore (CommandCreateFolder)

#pragma mark - Command
- (nullable NSProgress *)createFolder:(NSString *)folderName inside:(OCItem *)parentItem options:(nullable NSDictionary<OCCoreOption,id> *)options resultHandler:(nullable OCCoreActionResultHandler)resultHandler
{
	return ([self createFolder:folderName inside:parentItem options:options placeholderCompletionHandler:options[OCCoreOptionPlaceholderCompletionHandler] resultHandler:resultHandler]);
}

- (nullable NSProgress *)createFolder:(NSString *)folderName inside:(OCItem *)parentItem options:(nullable NSDictionary<OCCoreOption,id> *)options placeholderCompletionHandler:(nullable OCCorePlaceholderCompletionHandler)placeholderCompletionHandler resultHandler:(nullable OCCoreActionResultHandler)resultHandler
{
	OCCorePlaceholderCompletionHandler intermediatePlaceholderCompletionHandler = nil;
	__block OCItem *placeholderItem = nil;
	__block NSError *placeholderError = nil;

	if (folderName == nil) { return(nil); }
	if (parentItem == nil) { return(nil); }

	if (placeholderCompletionHandler != nil)
	{
		intermediatePlaceholderCompletionHandler = ^(NSError *error, OCItem *item) {
			placeholderItem = item;
			placeholderError = error;
		};
	}

	return ([self _enqueueSyncRecordWithAction:[[OCSyncActionCreateFolder alloc] initWithParentItem:parentItem folderName:folderName placeholderCompletionHandler:intermediatePlaceholderCompletionHandler] cancellable:NO preflightResultHandler:((placeholderCompletionHandler != nil) ? ^(NSError * _Nullable error) {
		placeholderCompletionHandler(placeholderError, placeholderItem);
	} : nil) resultHandler:resultHandler]);
}

@end
