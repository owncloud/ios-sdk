//
//  OCSyncAction+FileProvider.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 17.11.18.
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

#import "OCSyncAction+FileProvider.h"
#import "OCHTTPPipelineTask.h"
#import "NSURLSessionTaskMetrics+OCCompactSummary.h"
#import "OCVault+Internal.h"
#import "OCFeatureAvailability.h"

@implementation OCSyncAction (FileProviderProgressReporting)

- (void)setupProgressSupportForItem:(OCItem *)item options:(NSDictionary **)options syncContext:(OCSyncContext * _Nonnull)syncContext
{
	#if OC_FEATURE_AVAILABLE_FILEPROVIDER
	if (OCVault.hostHasFileProvider && self.core.postFileProviderNotifications && (item.fileID != nil) && (self.core.vault.fileProviderDomain!=nil))
	{
		/*
		 Check if a placeholder/file already exists here before registering this URL session for the item. Otherwise, the SDK may find itself on
		 the receiving end of this error:

		 [default] [ERROR] Failed registering URL session task <__NSCFBackgroundDownloadTask: 0x7f81efa08010>{ taskIdentifier: 1041 } with item 00000042oc9qntjidejl; Error Domain=com.apple.FileProvider Code=-1005 "The file doesn’t exist." UserInfo={NSFileProviderErrorNonExistentItemIdentifier=00000042oc9qntjidejl}

		 Error registering <__NSCFBackgroundDownloadTask: 0x7f81efa08010>{ taskIdentifier: 1041 } for 00000042oc9qntjidejl: Error Domain=com.apple.FileProvider Code=-1005 "The file doesn’t exist." UserInfo={NSFileProviderErrorNonExistentItemIdentifier=00000042oc9qntjidejl} [OCCoreSyncActionDownload.m:71|FULL]
		 */
		NSURL *localURL, *placeholderURL;

		if (((localURL = [self.core localURLForItem:item]) != nil) &&
		    ((placeholderURL = [NSFileProviderManager placeholderURLForURL:localURL]) != nil))
		{
			if ([[NSFileManager defaultManager] fileExistsAtPath:placeholderURL.path])
			{
				NSFileProviderDomain *fileProviderDomain = self.core.vault.fileProviderDomain;

				OCLogDebug(@"record %@ will register URLTask for %@", syncContext.syncRecord, item);

				OCHTTPRequestObserver observer = [^(OCHTTPPipelineTask *task, OCHTTPRequest *request, OCHTTPRequestObserverEvent event) {
					if ((event == OCHTTPRequestObserverEventTaskResume) && (task.urlSessionTask != nil))
					{
						OCLogDebug(@"record %@ is registering URLTask for %@", syncContext.syncRecord, item);

						[[NSFileProviderManager managerForDomain:fileProviderDomain] registerURLSessionTask:task.urlSessionTask forItemWithIdentifier:item.localID completionHandler:^(NSError * _Nullable error) {
							OCLogDebug(@"record %@ returned from registering URLTask %@ for %@ with error=%@", syncContext.syncRecord, task.urlSessionTask, item, error);

							if (error != nil)
							{
								OCLogError(@"error registering %@ for %@: %@", task.urlSessionTask, item.localID, error);
							}

							// File provider detail: the task may not be started until after this completionHandler was called
							task.urlSessionTask.resumeTaskDate = [NSDate new];
							[task.urlSessionTask resume];
						}];

						return (YES);
					}

					return (NO);
				} copy];

				if (*options == nil)
				{
					*options = @{ OCConnectionOptionRequestObserverKey : observer };
				}
				else
				{
					NSMutableDictionary *mutableOptions = [*options mutableCopy];

					mutableOptions[OCConnectionOptionRequestObserverKey] = observer;

					*options = mutableOptions;
				}
			}
		}
	}
	#endif /* OC_FEATURE_AVAILABLE_FILEPROVIDER */
}

@end

