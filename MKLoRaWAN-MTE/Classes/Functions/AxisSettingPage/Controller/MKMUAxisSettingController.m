//
//  MKMUAxisSettingController.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKMUAxisSettingController.h"

#import "MKMUAxisSettingDataModel.h"

@implementation MKMUAxisSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMUAxisSettingDataModel alloc] init];
    }
    return self;
}

@end
