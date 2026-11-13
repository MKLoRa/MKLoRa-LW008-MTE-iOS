//
//  MKMUFilterByRawDataController.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKMUFilterByRawDataController.h"
#import "MKMUFilterByRawDataModel.h"

@implementation MKMUFilterByRawDataController

- (instancetype)init {
    MKMUFilterByRawDataModel *model = [[MKMUFilterByRawDataModel alloc] init];
    return [super initWithProtocol:model];
}

@end
