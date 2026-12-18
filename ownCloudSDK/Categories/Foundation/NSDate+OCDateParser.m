//
//  NSDate+OCDateParser.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 10.03.18.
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

#import "NSDate+OCDateParser.h"

@implementation NSDate (OCDateParser)

+ (NSDateFormatter *)_ocDateFormatter
{
	static NSDateFormatter *dateFormatter;
	static dispatch_once_t onceToken;

	dispatch_once(&onceToken, ^{
		if ((dateFormatter = [NSDateFormatter new]) != nil)
		{
			[dateFormatter setLocale:[[NSLocale alloc] initWithLocaleIdentifier:@"en_US_POSIX"]];
			[dateFormatter setTimeZone:[NSTimeZone timeZoneWithName:@"GMT"]];
			[dateFormatter setDateFormat:@"EEE, dd MMM y HH:mm:ss zzz"];
		}
	});

	return (dateFormatter);
}

+ (NSDateFormatter *)_ocDateFormatterCompactUTC
{
	static NSDateFormatter *dateFormatter;
	static dispatch_once_t onceToken;

	dispatch_once(&onceToken, ^{
		if ((dateFormatter = [NSDateFormatter new]) != nil)
		{
			[dateFormatter setLocale:[[NSLocale alloc] initWithLocaleIdentifier:@"en_US_POSIX"]];
			[dateFormatter setTimeZone:[NSTimeZone timeZoneWithName:@"UTC"]];
			[dateFormatter setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
		}
	});

	return (dateFormatter);
}

+ (NSISO8601DateFormatter *)_ocDateFormatterISO8601WithFractionalSeconds
{
	static NSISO8601DateFormatter *dateFormatter;
	static dispatch_once_t onceToken;

	dispatch_once(&onceToken, ^{
		if ((dateFormatter = [NSISO8601DateFormatter new]) != nil)
		{
			dateFormatter.formatOptions = NSISO8601DateFormatWithInternetDateTime |
						      NSISO8601DateFormatWithDashSeparatorInDate |
						      NSISO8601DateFormatWithColonSeparatorInTime |
						      NSISO8601DateFormatWithColonSeparatorInTimeZone |
						      NSISO8601DateFormatWithFractionalSeconds;
		}
	});

	return (dateFormatter);
}

+ (NSISO8601DateFormatter *)_ocDateFormatterISO8601
{
	static NSISO8601DateFormatter *dateFormatter;
	static dispatch_once_t onceToken;

	dispatch_once(&onceToken, ^{
		if ((dateFormatter = [NSISO8601DateFormatter new]) != nil)
		{
			dateFormatter.formatOptions = NSISO8601DateFormatWithInternetDateTime |
						      NSISO8601DateFormatWithDashSeparatorInDate |
						      NSISO8601DateFormatWithColonSeparatorInTime |
						      NSISO8601DateFormatWithColonSeparatorInTimeZone;
		}
	});

	return (dateFormatter);
}

+ (NSDateFormatter *)_ocDateFormatterCompactLocalTimeZone
{
	static NSDateFormatter *dateFormatter;
	static dispatch_once_t onceToken;

	dispatch_once(&onceToken, ^{
		if ((dateFormatter = [NSDateFormatter new]) != nil)
		{
			[dateFormatter setLocale:[[NSLocale alloc] initWithLocaleIdentifier:@"en_US_POSIX"]];
			[dateFormatter setTimeZone:NSTimeZone.systemTimeZone];
			[dateFormatter setDateFormat:@"yyyy-MM-dd HH:mm:ss"];
		}
	});

	return (dateFormatter);
}

+ (instancetype)dateParsedFromString:(NSString *)dateString error:(NSError **)error
{
	return ([[self _ocDateFormatter] dateFromString:dateString]);
}

- (NSString *)davDateString
{
	return ([[[self class] _ocDateFormatter] stringFromDate:self]);
}

+ (instancetype)dateParsedFromCompactUTCString:(NSString *)dateString error:(NSError **)error
{
	NSDate *date;

	date = [[self _ocDateFormatterCompactUTC] dateFromString:dateString];

	if (date == nil) {
		date = [[self _ocDateFormatterISO8601] dateFromString:dateString];
	}

	if (date == nil) {
		date = [[self _ocDateFormatterISO8601WithFractionalSeconds] dateFromString:dateString];
	}

	return (date);
}

- (NSString *)compactUTCString
{
	return ([[[self class] _ocDateFormatterCompactUTC] stringFromDate:self]);
}

- (NSString *)compactUTCStringDateOnly
{
	NSString *dateString = [[[self class] _ocDateFormatterCompactUTC] stringFromDate:self];

	if (dateString.length >= 10)
	{
		return ([dateString substringToIndex:10]);
	}

	return (nil);
}

- (NSString *)compactISO8601String
{
	NSString *dateString = [[[self class] _ocDateFormatterISO8601] stringFromDate:self];

	if (dateString.length >= 10)
	{
		return (dateString);
	}

	return (nil);
}

- (NSString *)compactLocalTimeZoneString
{
	return ([[[self class] _ocDateFormatterCompactLocalTimeZone] stringFromDate:self]);
}

- (nullable NSString *)localizedStringWithTemplate:(NSString *)dateTemplate locale:(nullable NSLocale *)locale
{
	if (dateTemplate != nil)
	{
		NSString *localizedFormat;

		if (locale == nil)
		{
			locale = NSLocale.currentLocale;
		}

		if ((localizedFormat = [NSDateFormatter dateFormatFromTemplate:dateTemplate options:0 locale:locale]) != nil)
		{
			NSDateFormatter *formatter = [NSDateFormatter new];
			formatter.dateFormat = localizedFormat;

			return ([formatter stringFromDate:self]);
		}
	}

	return (nil);
}

@end
