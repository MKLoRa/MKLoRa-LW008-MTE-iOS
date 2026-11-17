//
//  MKMULoRaAppSettingController.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKMULoRaAppSettingController.h"

#import "MKMULoRaAppSettingModel.h"
#import "MKMUMessageTypeController.h"

@implementation MKMULoRaAppSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMULoRaAppSettingModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override

- (void)pushToMessageTypePage {
    MKMUMessageTypeController *vc = [[MKMUMessageTypeController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.rightButton setImage:LOADICON(@"MKLoRaWAN-MTE", @"MKMULoRaAppSettingController", @"mu_slotSaveIcon.png") forState:UIControlStateNormal];
}

@end
