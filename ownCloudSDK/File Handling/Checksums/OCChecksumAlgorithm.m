//
//  OCChecksumAlgorithm.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 21.06.18.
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

#import "OCChecksumAlgorithm.h"
#import "NSError+OCError.h"
#import "OCLogger.h"

@implementation OCChecksumAlgorithm

#pragma mark - Registration and lookup
+ (NSMutableDictionary <OCChecksumAlgorithmIdentifier, Class> *)_algorithmsByIdentifier
{
	static dispatch_once_t onceToken;
	static NSMutableDictionary *algorithmsByIdentifier;
	dispatch_once(&onceToken, ^{
		algorithmsByIdentifier = [NSMutableDictionary new];
	});

	return (algorithmsByIdentifier);
}

+ (OCChecksumAlgorithm *)algorithmForIdentifier:(OCChecksumAlgorithmIdentifier)identifier
{
	Class algorithmClass = Nil;

	if (identifier != nil)
	{
		@synchronized(self)
		{
			algorithmClass = [[self _algorithmsByIdentifier] objectForKey:identifier];
		}
	}

	return ([algorithmClass new]);
}

+ (dispatch_queue_t)computationQueue
{
	static dispatch_once_t onceToken;
	static dispatch_queue_t computationQueue = NULL;

	dispatch_once(&onceToken, ^{
		computationQueue = dispatch_get_global_queue(QOS_CLASS_DEFAULT, 0);
	});

	return(computationQueue);
}

+ (void)registerAlgorithmClass:(Class)algorithmClass
{
	OCChecksumAlgorithmIdentifier algorithmID;

	if ((algorithmID = [algorithmClass identifier]) != nil)
	{
		@synchronized(self)
		{
			[self _algorithmsByIdentifier][algorithmID] = algorithmClass;
		}
	}
}

#pragma mark - Algorithm interface
+ (OCChecksumAlgorithmIdentifier)identifier
{
	return(nil);
}

- (void)computeChecksumForFileAtURL:(NSURL *)fileURL completionHandler:(OCChecksumComputationCompletionHandler)completionHandler
{
	if (completionHandler == nil) { return; }

	if (fileURL == nil)
	{
		completionHandler(OCError(OCErrorInsufficientParameters), nil);
		return;
	}

	dispatch_async(OCChecksumAlgorithm.computationQueue, ^{
		NSInputStream *inputStream;
		NSError *error = nil;
		OCChecksum *checksum = nil;

		if ((inputStream = [NSInputStream inputStreamWithURL:fileURL]) != nil)
		{
			do {
				if (inputStream.streamError != nil) { break; }

				[inputStream open];

				if (inputStream.streamError != nil) { break; }

				checksum = [self computeChecksumForInputStream:inputStream error:&error];
			} while(NO);

			if (inputStream.streamStatus != NSStreamStatusClosed)
			{
				[inputStream close];
			}

			if ((error==nil) && (inputStream.streamError != nil))
			{
				error = inputStream.streamError;

				OCLogError(@"Checksum computation on %@ failed due to error=%@", fileURL, error);
			}
		}

		completionHandler(error, checksum);
	});
}

- (void)verifyChecksum:(OCChecksum *)checksum forFileAtURL:(NSURL *)fileURL completionHandler:(OCChecksumVerificationCompletionHandler)completionHandler
{
	if (completionHandler == nil) { return; }

	if (checksum == nil)
	{
		completionHandler(OCError(OCErrorInsufficientParameters), NO, nil);
		return;
	}

	if (fileURL == nil)
	{
		completionHandler(OCError(OCErrorInsufficientParameters), NO, nil);
		return;
	}

	[self computeChecksumForFileAtURL:fileURL completionHandler:^(NSError *error, OCChecksum *computedChecksum) {
		completionHandler(error, [computedChecksum isEqual:checksum], computedChecksum);
	}];
}

- (OCChecksum *)computeChecksumForData:(NSData *)data error:(NSError **)error
{
	NSInputStream *inputStream;

	if (data != nil)
	{
		if ((inputStream = [NSInputStream inputStreamWithData:data]) != nil)
		{
			return ([self computeChecksumForInputStream:inputStream error:error]);
		}
	}

	return (nil);
}

#pragma mark - Algorithm implementation
- (OCChecksum *)computeChecksumForInputStream:(NSInputStream *)inputStream error:(NSError **)error
{
	if (error != NULL)
	{
		*error = OCError(OCErrorFeatureNotImplemented);
	}

	return (nil);
}

@end
