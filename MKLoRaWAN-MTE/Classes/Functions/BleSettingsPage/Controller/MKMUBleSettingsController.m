//
//  MKMUBleSettingsController.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKMUBleSettingsController.h"

#import "MKMUBleSettingsModel.h"

@implementation MKMUBleSettingsController

- (instancetype)init {
    if (self = [super init]) {
        MKMUBleSettingsModel *model = [[MKMUBleSettingsModel alloc] init];
        model.settingsController = self;
        self.protocol = model;
    }
    return self;
}

@end
