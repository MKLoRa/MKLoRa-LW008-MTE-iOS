//
//  MKMULoRaController.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKMULoRaController.h"

#import "MKMULoRaPageModel.h"

#import "MKLoRaApplicationController.h"

#import "MKMULoRaAppSettingModel.h"
#import "MKLoRaFullSettingController.h"
#import "MKMULoRaSettingModel.h"

@implementation MKMULoRaController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMULoRaPageModel alloc] init];
    }
    return self;
}

#pragma mark - super method
- (void)leftButtonMethod {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_mu_popToRootViewControllerNotification" object:nil];
}

#pragma mark - Subclass Override

- (void)pushToLoRaSettingPage {
    MKLoRaFullSettingController *vc = [[MKLoRaFullSettingController alloc] initWithProtocol:[[MKMULoRaSettingModel alloc] init]];
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)pushToLoRaApplicationPage {
    MKLoRaApplicationController *vc = [[MKLoRaApplicationController alloc] init];
    vc.protocol = [[MKMULoRaAppSettingModel alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
