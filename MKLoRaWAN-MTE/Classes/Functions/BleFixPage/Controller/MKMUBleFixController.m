//
//  MKMUBleFixController.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKMUBleFixController.h"
#import "MKMUBleFixDataModel.h"

@implementation MKMUBleFixController

- (instancetype)init {
    MKMUBleFixDataModel *model = [[MKMUBleFixDataModel alloc] init];
    return [super initWithProtocol:model];
}

@end
