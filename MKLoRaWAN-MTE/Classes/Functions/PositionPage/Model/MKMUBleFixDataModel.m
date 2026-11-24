//
//  MKMUBleFixDataModel.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKMUBleFixDataModel.h"

#import "MKMacroDefines.h"

#import "MKMUInterface.h"
#import "MKMUInterface+MKMUConfig.h"

#import "MKFilterByMacController.h"
#import "MKFilterByAdvNameController.h"

#import "MKMUFilterByMacModel.h"
#import "MKMUFilterByAdvNameModel.h"
#import "MKFilterByRawDataController.h"
#import "MKMUFilterByRawDataModel.h"

@interface MKMUBleFixDataModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKMUBleFixDataModel

@synthesize pageTitle = _pageTitle;

#pragma mark - MKFilterBleFixProtocol

- (NSString *)pageTitle {
    return @"Bluetooth Fix";
}


/// MTE 硬件不支持 Scanning Type/PHY，固定为 1M PHY (BLE 4.x)
- (NSInteger)phy {
    return 0;
}

- (NSArray<NSString *> *)priorityDataList {
    return @[@"Time Priority", @"RSSI Priority"];
}

- (NSArray<NSString *> *)phyDataList {
    return @[@"1M PHY (BLE 4.x)"];
}

- (NSArray<NSString *> *)relationshipDataList {
    return @[@"Null", @"Only MAC", @"Only ADV Name", @"Only Raw Data",
             @"ADV Name & Raw Data", @"MAC & ADV Name & Raw Data", @"ADV Name | Raw Data"];
}

- (void)timeoutTextFieldValueChanged:(NSString *)value {
    self.timeout = value;
}

- (void)numberOfMACTextFieldValueChanged:(NSString *)value {
    self.number = value;
}

- (void)priorityChanged:(NSInteger)dataListIndex {
    self.priority = dataListIndex;
}

- (void)phyChanged:(NSInteger)dataListIndex {
    // MTE 硬件不支持 PHY 切换，忽略
}

- (void)rssiSliderValueChanged:(NSInteger)value {
    self.rssi = value;
}

- (void)relationshipChanged:(NSInteger)dataListIndex {
    self.relationship = dataListIndex;
}

- (void)pushFilterByMACControllerWithNav:(UINavigationController *)nav {
    MKFilterByMacController *vc = [[MKFilterByMacController alloc] init];
    MKMUFilterByMacModel *model = [[MKMUFilterByMacModel alloc] init];
    model.pageTitle = @"Filter by MAC";
    vc.protocol = (id<MKFilterByMacProtocol>)model;
    [nav pushViewController:vc animated:YES];
}

- (void)pushFilterByAdvNameControllerWithNav:(UINavigationController *)nav {
    MKFilterByAdvNameController *vc = [[MKFilterByAdvNameController alloc] init];
    MKMUFilterByAdvNameModel *model = [[MKMUFilterByAdvNameModel alloc] init];
    model.pageTitle = @"Filter by ADV Name";
    vc.protocol = (id<MKFilterByAdvNameProtocol>)model;
    [nav pushViewController:vc animated:YES];
}

- (void)pushFilterByRawDataControllerWithNav:(UINavigationController *)nav {
    MKFilterByRawDataController *vc = [[MKFilterByRawDataController alloc] initWithProtocol:[[MKMUFilterByRawDataModel alloc] init]];
    [nav pushViewController:vc animated:YES];
}

- (BOOL)hasPayloadContentsSection {
    return NO;
}

- (NSString *)payloadContentsTitle {
    return nil;
}

- (void)pushPayloadContentsControllerWithNav:(UINavigationController *)nav {
    // never called
}

#pragma mark - 原有 read / config 流程

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readBlePositioningTimeout]) {
            [self operationFailedBlockWithMsg:@"Read Timeout Error" block:failedBlock];
            return;
        }
        if (![self readBlePositioningMac]) {
            [self operationFailedBlockWithMsg:@"Read Number Error" block:failedBlock];
            return;
        }
        if (![self readBlePriority]) {
            [self operationFailedBlockWithMsg:@"Read Ble Priority Error" block:failedBlock];
            return;
        }
        if (![self readFilterRssi]) {
            [self operationFailedBlockWithMsg:@"Read Filter Rssi Error" block:failedBlock];
            return;
        }
        if (![self readFilterRelationship]) {
            [self operationFailedBlockWithMsg:@"Read Filter Relationship Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configBlePositioningTimeout]) {
            [self operationFailedBlockWithMsg:@"Config Timeout Error" block:failedBlock];
            return;
        }
        if (![self configBlePositioningMac]) {
            [self operationFailedBlockWithMsg:@"Config Number Error" block:failedBlock];
            return;
        }
        if (![self configBlePriority]) {
            [self operationFailedBlockWithMsg:@"Config Ble Priority Error" block:failedBlock];
            return;
        }
        if (![self configFilterRssi]) {
            [self operationFailedBlockWithMsg:@"Config Filter Rssi Error" block:failedBlock];
            return;
        }
        if (![self configFilterRelationship]) {
            [self operationFailedBlockWithMsg:@"Config Filter Relationship Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface
- (BOOL)readBlePositioningTimeout {
    __block BOOL success = NO;
    [MKMUInterface mu_readBlePositioningTimeoutWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.timeout = returnData[@"result"][@"timeout"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBlePositioningTimeout {
    __block BOOL success = NO;
    [MKMUInterface mu_configBlePositioningTimeout:[self.timeout integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readBlePositioningMac {
    __block BOOL success = NO;
    [MKMUInterface mu_readBlePositioningNumberOfMacWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.number = returnData[@"result"][@"number"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBlePositioningMac {
    __block BOOL success = NO;
    [MKMUInterface mu_configBlePositioningNumberOfMac:[self.number integerValue] sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readBlePriority {
    __block BOOL success = NO;
    [MKMUInterface mu_readBluetoothFixMechanismWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.priority = [returnData[@"result"][@"priority"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configBlePriority {
    __block BOOL success = NO;
    [MKMUInterface mu_configBluetoothFixMechanism:self.priority sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFilterRssi {
    __block BOOL success = NO;
    [MKMUInterface mu_readRssiFilterValueWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.rssi = [returnData[@"result"][@"rssi"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configFilterRssi {
    __block BOOL success = NO;
    [MKMUInterface mu_configRssiFilterValue:self.rssi sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readFilterRelationship {
    __block BOOL success = NO;
    [MKMUInterface mu_readFilterRelationshipWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.relationship = [returnData[@"result"][@"relationship"] integerValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configFilterRelationship {
    __block BOOL success = NO;
    [MKMUInterface mu_configFilterRelationship:self.relationship sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"BleFixParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.timeout) || [self.timeout integerValue] < 1 || [self.timeout integerValue] > 10) {
        return NO;
    }
    if (!ValidStr(self.number) || [self.number integerValue] < 1 || [self.number integerValue] > 15) {
        return NO;
    }
    if (self.rssi < -127 || self.rssi > 0) {
        return NO;
    }
    return YES;
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("BleFixQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
