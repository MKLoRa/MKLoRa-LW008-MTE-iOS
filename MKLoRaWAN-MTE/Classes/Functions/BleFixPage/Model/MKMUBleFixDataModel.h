//
//  MKMUBleFixDataModel.h
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKMTEFilterBleFixProtocol.h"

NS_ASSUME_NONNULL_BEGIN

/// 实现 MKMTEFilterBleFixProtocol 的业务 Model
@interface MKMUBleFixDataModel : NSObject <MKMTEFilterBleFixProtocol>

/// 1~10
@property (nonatomic, copy)NSString *timeout;

/// 1~15
@property (nonatomic, copy)NSString *number;

/// @"0":Time Priority, @"1":Rssi Priority.
@property (nonatomic, assign)NSInteger priority;

/// -127~0
@property (nonatomic, assign)NSInteger rssi;

/// @[@"Null",@"Only MAC",@"Only ADV Name",@"Only Raw Data",@"ADV Name & Raw Data",@"MAC & ADV Name & Raw Data",@"ADV Name | Raw Data"]
@property (nonatomic, assign)NSInteger relationship;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
