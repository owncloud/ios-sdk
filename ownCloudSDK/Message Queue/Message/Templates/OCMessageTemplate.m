//
//  OCMessageTemplate.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 30.03.20.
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

#import "OCMessageTemplate.h"

static NSMutableDictionary<OCMessageTemplateIdentifier, OCMessageTemplate *> *sTemplatesByIdentifier;

@implementation OCMessageTemplate

+ (void)registerTemplates:(NSArray<OCMessageTemplate *> *)syncIssueTemplates
{
	static dispatch_once_t onceToken;
	dispatch_once(&onceToken, ^{
		sTemplatesByIdentifier = [NSMutableDictionary new];
	});

	@synchronized(self)
	{
		for (OCMessageTemplate *syncIssueTemplate in syncIssueTemplates)
		{
			[sTemplatesByIdentifier setObject:syncIssueTemplate forKey:syncIssueTemplate.identifier];
		}
	}
}

+ (nullable OCMessageTemplate *)templateForIdentifier:(OCMessageTemplateIdentifier)templateIdentifier
{
	@synchronized(self)
	{
		return ([sTemplatesByIdentifier objectForKey:templateIdentifier]);
	}
}

+ (nullable NSArray<OCMessageTemplate *> *)templates
{
	@synchronized(self)
	{
		return (sTemplatesByIdentifier.allValues);
	}
}

+ (instancetype)templateWithIdentifier:(OCMessageTemplateIdentifier)identifier categoryName:(nullable NSString *)categoryName choices:(NSArray<OCMessageChoice *> *)choices options:(nullable OCMessageTemplateOptions)options
{
	OCMessageTemplate *template = [OCMessageTemplate new];

	template.identifier = identifier;
	template.categoryName = categoryName;
	template.choices = choices;
	template.options = options;

	return (template);
}

@end
