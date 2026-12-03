//
//  OCHTTPRequest+Stream.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 31.07.21.
//  Copyright © 2021 ownCloud GmbH. All rights reserved.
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

#import "OCHTTPRequest+Stream.h"
#import "OCHTTPPipelineTask.h"

@implementation OCHTTPRequest (Stream)

+ (OCRunLoopThread *)sharedStreamThread
{
	static dispatch_once_t onceToken;
	static OCRunLoopThread *sharedStreamThread;

	dispatch_once(&onceToken, ^{
		sharedStreamThread = [OCRunLoopThread runLoopThreadNamed:@"OCHTTP Shared Stream Thread"];
	});

	return (sharedStreamThread);
}

- (BOOL)shouldStreamResponse
{
	return (self.ephermalStreamHandler != nil);
}

- (void)handleResponseStreamData:(NSData *)data forPipelineTask:(OCHTTPPipelineTask *)pipelineTask
{
	NSOutputStream *outStream = nil;

	@synchronized(self)
	{
		// Create input/output stream pair if none exists
		if ((outStream = _streamingResponseBodyOutputStream) == nil)
		{
			OCHTTPRequestEphermalStreamHandler ephermalStreamHandler = self.ephermalStreamHandler;

			if (ephermalStreamHandler != nil)
			{
				NSInputStream *inStream;

				// Create stream pair with shared buffer
				const NSUInteger sharedBufferSize = 8192;
				[NSStream getBoundStreamsWithBufferSize:sharedBufferSize inputStream:&inStream outputStream:&outStream];

				_streamingResponseBodyInputStream = inStream;
				_streamingResponseBodyOutputStream = outStream;

				// Schedule outStream on shared stream thread
				[OCHTTPRequest.sharedStreamThread dispatchBlockToRunLoopAsync:^{
					[outStream scheduleInRunLoop:NSRunLoop.currentRunLoop forMode:NSDefaultRunLoopMode];
					[outStream open];

					ephermalStreamHandler(self, pipelineTask.response, inStream, nil);
				}];
			}
		}
	}

	// Write data to outStream on shared stream thread
	[OCHTTPRequest.sharedStreamThread dispatchBlockToRunLoopAsync:^{
		@autoreleasepool {
			uint8_t *p_data = (uint8_t *)data.bytes;
			NSUInteger remainingBytes = data.length;

			while (remainingBytes > 0)
			{
				NSInteger writtenBytes = [outStream write:p_data maxLength:remainingBytes];

				if (writtenBytes >= 0)
				{
					remainingBytes -= writtenBytes;
					p_data += writtenBytes;
				}
				else
				{
					OCLogError(@"Error writing stream: %@", outStream.streamError);
				}
			}
		}
	}];
}

- (void)closeResponseStreamWithError:(NSError *)error forPipelineTask:(OCHTTPPipelineTask *)pipelineTask
{
	NSOutputStream *outStream = nil;

	if ((outStream = _streamingResponseBodyOutputStream) != nil)
	{
		// Close outStream on shared stream thread
		[OCHTTPRequest.sharedStreamThread dispatchBlockToRunLoopAsync:^{
			[outStream close];
		}];
	}

	OCHTTPRequestEphermalStreamHandler ephermalStreamHandler;

	if ((ephermalStreamHandler = self.ephermalStreamHandler) != nil)
	{
		// Signal end of stream (and any stream error) to stream handler on shared stream thread
		[OCHTTPRequest.sharedStreamThread dispatchBlockToRunLoopAsync:^{
			ephermalStreamHandler(self, pipelineTask.response, nil, nil);
		}];
	}
}

@end
