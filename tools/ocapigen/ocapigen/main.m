//
//  main.m
//  ocapigen
//
//  Created by Felix Schwarz on 26.01.22.
//  Copyright © 2022 ownCloud GmbH. All rights reserved.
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
#import "OCYAMLParser.h"
#import "OCSchema.h"
#import "OCCodeGeneratorObjC.h"

typedef NS_ENUM(NSInteger, CLParameter)
{
	CLParameterNone,
	CLParameterSourceYAMLFile,
	CLParameterTargetFolder,
	CLParameterTargetGenerator
};

int main(int argc, const char * argv[]) {
	@autoreleasepool {
		NSError *error = nil;
		NSArray<NSString *> *arguments = NSProcessInfo.processInfo.arguments;
		CLParameter parameter = CLParameterNone;
		Class generatorClass = Nil;

		NSURL *srcYamlURL = nil;
		NSURL *targetFolderURL = nil;

		NSString *workingDirectoryPath = NSFileManager.defaultManager.currentDirectoryPath;

		NSLog(@"Working directory path: %@", workingDirectoryPath);

		for (NSString *argument in arguments)
		{
			if (parameter == CLParameterNone)
			{
				if ([argument isEqual:@"--yaml"])   { parameter = CLParameterSourceYAMLFile; }
				if ([argument isEqual:@"--target"]) { parameter = CLParameterTargetFolder; }
				if ([argument isEqual:@"--generator"]) { parameter = CLParameterTargetGenerator; }
			}
			else
			{
				switch (parameter)
				{
					case CLParameterNone:
					break;

					case CLParameterSourceYAMLFile:
						if ((srcYamlURL = [NSURL URLWithString:argument]) == nil)
						{
							srcYamlURL = [NSURL fileURLWithPath:argument];
						}
					break;

					case CLParameterTargetFolder:
						targetFolderURL = [NSURL fileURLWithPath:argument];
					break;

					case CLParameterTargetGenerator:
						if ([argument isEqual:@"objc"])
						{
							generatorClass = OCCodeGeneratorObjC.class;
						}
					break;
				}

				parameter = CLParameterNone;
			}
		}

		if ((srcYamlURL == nil) || (targetFolderURL == nil) || (generatorClass == Nil))
		{
			NSLog(@"error: missing parameters.");
			return (-1);
		}

		NSString *yamlFileContents = [NSString stringWithContentsOfURL:srcYamlURL encoding:NSUTF8StringEncoding error:&error];
		OCYAMLParser *parser = [[OCYAMLParser alloc] initWithFileContents:yamlFileContents];

		[parser parse];

		OCYAMLNode *schemasNode = [parser nodeForPath:@"#/components/schemas"];

		OCCodeGenerator *generator = [[generatorClass alloc] initWithTargetFolder:targetFolderURL];

		for (OCYAMLNode *schemaNode in schemasNode.children)
		{
			OCSchema *schema;

			if ((schema = [[OCSchema alloc] initWithYAMLNode:schemaNode parser:parser]) != nil)
			{
				[generator addSchema:schema];
			}

			// NSLog(@"%@", schemaNode.childrenByName[@"properties"].childrenByName.allKeys);
		}

		[generator generate];
	}

	return 0;
}
