//
//  MKMUOutdoorFixController.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/5.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import "MKMUOutdoorFixController.h"

#import "MKMUOutdoorFixModel.h"

@implementation MKMUOutdoorFixController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMUOutdoorFixModel alloc] init];
    }
    return self;
}

@end
