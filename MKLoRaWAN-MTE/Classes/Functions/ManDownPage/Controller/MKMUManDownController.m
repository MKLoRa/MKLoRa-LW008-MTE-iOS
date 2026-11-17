//
//  MKMUManDownController.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKMUManDownController.h"

#import "MKMUManDownDataModel.h"

@implementation MKMUManDownController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMUManDownDataModel alloc] init];
    }
    return self;
}

@end
