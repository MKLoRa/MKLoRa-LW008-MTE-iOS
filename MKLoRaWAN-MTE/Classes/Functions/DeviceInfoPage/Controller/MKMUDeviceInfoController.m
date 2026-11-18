//
//  MKMUDeviceInfoController.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKMUDeviceInfoController.h"

#import "MKMUDeviceInfoModel.h"

#import "MKLoRaUpdateController.h"
#import "MKMUUpdateModel.h"
#import "MKMUSelftestController.h"
#import "MKLoRaDebuggerController.h"
#import "MKMUDebuggerModel.h"
#import "MKMUBatteryConsumptionController.h"

@interface MKMUDeviceInfoController ()<UITableViewDelegate>

@end

@interface MKLoRaDeviceInfoController (MKSuperCall)
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
@end

@implementation MKMUDeviceInfoController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMUDeviceInfoModel alloc] init];
    }
    return self;
}

#pragma mark - UITableViewDelegate
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 1 && indexPath.row == 0) {
        //DFU
        MKLoRaUpdateController *vc = [[MKLoRaUpdateController alloc] init];
        MKMUUpdateModel *updateModel = [[MKMUUpdateModel alloc] init];
        vc.protocol = updateModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 5 && indexPath.row == 0) {
        //Battery Consumption Information
        MKMUBatteryConsumptionController *vc = [[MKMUBatteryConsumptionController alloc] init];
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 6 && indexPath.row == 0) {
        //Debugger Mode
        MKLoRaDebuggerController *vc = [[MKLoRaDebuggerController alloc] init];
        MKMUDebuggerModel *debuggerModel = [[MKMUDebuggerModel alloc] init];
        debuggerModel.macAddress = self.protocol.macAddress;
        vc.protocol = debuggerModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
}

#pragma mark - event method
- (void)handleTripleTap {
    MKMUSelftestController *vc = [[MKMUSelftestController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
