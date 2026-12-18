//
//  OCQueryCondition+SQLBuilder.m
//  ownCloudSDK
//
//  Created by Felix Schwarz on 18.03.19.
//  Copyright © 2019 ownCloud GmbH. All rights reserved.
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

#import "OCQueryCondition+SQLBuilder.h"
#import "OCLogger.h"
#import "OCMacros.h"
#import "NSString+OCSQLTools.h"

@implementation OCQueryCondition (SQLBuilder)

- (NSString *)buildSQLQueryWithPropertyColumnNameMap:(NSDictionary<OCItemPropertyName, NSString *> *)propertyColumnNameMap parameters:(NSArray **)outParameters error:(NSError **)error
{
	NSString *query = nil;
	NSArray *parameters = nil;

	switch (self.operator)
	{
		case OCQueryConditionOperatorPropertyGreaterThanValue:
			query = [[NSString alloc] initWithFormat:@"(%@ > ?)", propertyColumnNameMap[self.property]];
			parameters = @[ self.value ];
		break;

		case OCQueryConditionOperatorPropertyLessThanValue:
			query = [[NSString alloc] initWithFormat:@"(%@ < ?)", propertyColumnNameMap[self.property]];
			parameters = @[ self.value ];
		break;

		case OCQueryConditionOperatorPropertyEqualToValue:
			query = [[NSString alloc] initWithFormat:@"(%@ = ?)", propertyColumnNameMap[self.property]];
			parameters = @[ self.value ];
		break;

		case OCQueryConditionOperatorPropertyNotEqualToValue:
			query = [[NSString alloc] initWithFormat:@"(%@ IS NOT ?)", propertyColumnNameMap[self.property]];
			parameters = @[ self.value ];
		break;

		case OCQueryConditionOperatorPropertyHasPrefix:
			query = [[NSString alloc] initWithFormat:@"(%@ LIKE ?)", propertyColumnNameMap[self.property]];
			parameters = @[ [NSString stringWithFormat:@"%@%%", [self.value stringBySQLLikeEscaping]] ];
		break;

		case OCQueryConditionOperatorPropertyHasSuffix:
			query = [[NSString alloc] initWithFormat:@"(%@ LIKE ?)", propertyColumnNameMap[self.property]];
			parameters = @[ [NSString stringWithFormat:@"%%%@", [self.value stringBySQLLikeEscaping]] ];
		break;

		case OCQueryConditionOperatorPropertyContains:
			query = [[NSString alloc] initWithFormat:@"(%@ LIKE ?)", propertyColumnNameMap[self.property]];
			parameters = @[ [NSString stringWithFormat:@"%%%@%%", [self.value stringBySQLLikeEscaping]] ];
		break;

		case OCQueryConditionOperatorAnd:
		case OCQueryConditionOperatorOr: {
			NSArray <OCQueryCondition *> *conditions;

			if ((conditions = OCTypedCast(self.value, NSArray)) != nil)
			{
				NSMutableString *queryString = [NSMutableString new];
				NSMutableArray *combinedParameters = [NSMutableArray new];
				NSString *operatorString = (self.operator == OCQueryConditionOperatorAnd) ? @"AND" : @"OR";

				for (OCQueryCondition *condition in conditions)
				{
					NSArray *conditionParameters = nil;
					NSString *conditionQueryString = nil;

					if ((conditionQueryString = [condition buildSQLQueryWithPropertyColumnNameMap:propertyColumnNameMap parameters:&conditionParameters error:NULL]) != nil)
					{
						if (queryString.length > 0)
						{
							[queryString appendFormat:@" %@ %@", operatorString, conditionQueryString];
						}
						else
						{
							[queryString appendString:conditionQueryString];
						}

						if (conditionParameters.count > 0)
						{
							[combinedParameters addObjectsFromArray:conditionParameters];
						}
					}
				}

				query = [NSString stringWithFormat:@"(%@)", queryString];
				parameters = combinedParameters;
			}
			else
			{
				OCLogError(@"AND/OR condition value is not an array of conditions");
			}
		}
		break;

		case OCQueryConditionOperatorNegate: {
			OCQueryCondition *condition;

			if ((condition = OCTypedCast(self.value, OCQueryCondition)) != nil)
			{
				query = [NSString stringWithFormat:@"(NOT %@)", [condition buildSQLQueryWithPropertyColumnNameMap:propertyColumnNameMap parameters:&parameters error:NULL]];
			}
			else
			{
				OCLogError(@"Negate condition value is not a condition");
			}
		}
		break;
	}

	if ((self.sortBy != nil) && (query != nil))
	{
		NSString *sortByColumnName;

		if ((sortByColumnName = propertyColumnNameMap[self.sortBy]) != nil)
		{
			query = [query stringByAppendingFormat:@" ORDER BY %@ %@", sortByColumnName, (self.sortAscending ? @"ASC" : @"DESC")];
		}
	}

	if (self.maxResultCount != nil)
	{
		query = [query stringByAppendingFormat:@" LIMIT %@", self.maxResultCount];
	}

	*outParameters = parameters;

	return (query);
}

@end
