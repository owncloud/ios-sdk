//
//  OCProcessManager.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 20.12.18.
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
#import "OCProcessSession.h"
#import "OCLogTag.h"

NS_ASSUME_NONNULL_BEGIN

@interface OCProcessManager : NSObject <OCLogTagging>

@property(nonatomic,readonly,strong) OCProcessSession *processSession; //!< Session of this process
@property(nonatomic,readonly,strong) NSArray <OCProcessSession *> *sessions;

@property(nonatomic,readonly,strong) dispatch_queue_t timeoutQueue;

@property(class,nonatomic,readonly,strong) OCProcessManager *sharedProcessManager;

+ (BOOL)isProcessExtension; //!< Returns YES if this process is an extension.

- (void)processDidFinishLaunching; //!< Signal that this process has finished launching
- (void)processWillTerminate; //!< Signal that this process is about to terminate

- (BOOL)isSessionValid:(OCProcessSession *)session usingThoroughChecks:(BOOL)thoroughChecks; //!< Returns YES if the process described by the session is still running

- (BOOL)isSessionWithCurrentProcessBundleIdentifier:(OCProcessSession *)session; //!< Returns YES if the session describes a process with the same bundle identifier as the current process
- (BOOL)isAnyInstanceOfSessionProcessRunning:(OCProcessSession *)session; //!< Returns YES if *a* copy of the process described in the session is currently running (it doesn't have to be the instance described in the session)

- (OCProcessSession *)findLatestSessionForProcessOf:(OCProcessSession *)session; //!< Returns the latest OCProcessSession with the same bundleIdentifier. If none was found, returns the session that was passed in.
- (nullable OCProcessSession *)findLatestSessionForProcessWithBundleIdentifier:(NSString *)bundleIdentifier; //!< Returns the first session found in .sessions to match the provided bundleIdentifier.

- (void)pingSession:(OCProcessSession *)session withTimeout:(NSTimeInterval)timeout completionHandler:(void(^)(BOOL responded, OCProcessSession *latestSession))completionHandler;

#pragma mark - System boot time
+ (nullable NSNumber *)bootTimestamp;

@end

NS_ASSUME_NONNULL_END
