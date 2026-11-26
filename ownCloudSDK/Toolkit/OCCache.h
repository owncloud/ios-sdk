//
//  OCCache.h
//  ownCloudSDK
//
//  Created by Felix Schwarz on 27.04.18.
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

#define OCCacheLimitNone 0

NS_ASSUME_NONNULL_BEGIN

@interface OCCache<K,V> : NSObject
{
	NSMutableDictionary<K, V> *_valuesByKey;
	NSMutableArray<K> *_recentlyUsedKeys;

	NSMutableDictionary<K, NSNumber *> *_costByKey;

	NSUInteger _currentCost;
	NSUInteger _totalCostLimit;

	NSUInteger _countLimit;
}

@property(assign) NSUInteger countLimit;	//!< Impose limit on the maximum number of key-value pairs. If the limit is exceeded, least recently used key-value pairs are removed first. A value of OCCacheLimitNone (default) means no limit.
@property(assign) NSUInteger totalCostLimit;	//!< Impose limit on the maximum cost of key-value pairs. If the limit is exceeded, least recently used key-value pairs are removed first. A value of OCCacheLimitNone (default) means no limit.

#pragma mark - Retrieval
- (nullable V)objectForKey:(K)key;

#pragma mark - Modification
- (void)setObject:(V)obj forKey:(K)key;

- (void)setObject:(V)obj forKey:(K)key cost:(NSUInteger)cost;
- (void)setCost:(NSUInteger)cost forKey:(K)key;

- (void)removeObjectForKey:(K)key;

#pragma mark - Cache Cleaning
- (void)clearCache; //!< Removes all contents from the cache

@end

NS_ASSUME_NONNULL_END
