//
//  OCMacros.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 03.03.18.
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

#ifndef OCMacros_h
#define OCMacros_h

#import "OCLocale.h"

// Macros to simplify usage of dispatch groups (and allow switching to more efficient mechanisms in the future)
#define OCWaitInit(label) 	  	dispatch_group_t label = dispatch_group_create()
#define OCWaitInitAndStartTask(label) 	dispatch_group_t label = dispatch_group_create(); \
				  	dispatch_group_enter(label)
#define OCWaitWillStartTask(label)	dispatch_group_enter(label)
#define OCWaitDidFinishTask(label)	dispatch_group_leave(label)
#define OCWaitForCompletion(label)	dispatch_group_wait(label, DISPATCH_TIME_FOREVER)
#define OCWaitForCompletionWithTimeout(label,timeout)	dispatch_group_wait(label, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(timeout * NSEC_PER_SEC)))
#define OCWaitOnCompletion(label,queue,block) dispatch_group_notify(label, queue, block);

// Macros to simplify the use of async APIs in a synchronous fashion
#define OCSyncExec(label,code)	dispatch_semaphore_t label = dispatch_semaphore_create(0); \
				code \
				dispatch_semaphore_wait(label, DISPATCH_TIME_FOREVER)

#define OCSyncExecDone(label)	dispatch_semaphore_signal(label)

#define OCTypedCast(var,className) ([var isKindOfClass:[className class]] ? ((className *)var) : nil)
#define OCConformanceCast(var,protocolName) ([var conformsToProtocol:@protocol(protocolName)] ? ((id<protocolName>)var) : nil)

// nil-aware comparisons
#define OCNANotEqual(a,b) ((![(a) isEqual:(b)]) && ((a) != (b)))
#define OCNAIsEqual(a,b)  (([(a) isEqual:(b)]) || ((a) == (b)))

// debug description
#define OCExpandVar(var) ((_##var!=nil) ? [@", " #var ": " stringByAppendingString:_##var.description] : @"")

// nil -> NSNull wrapper/unwrapper
#define OCNullProtect(object) (((object)!=nil) ? (object) : NSNull.null)
#define OCNullResolved(object) ([(object) isKindOfClass:[NSNull class]] ? nil : (object))

#endif /* OCMacros_h */
