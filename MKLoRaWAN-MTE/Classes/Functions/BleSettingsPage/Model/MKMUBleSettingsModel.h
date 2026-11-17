//
//  MKMUBleSettingsModel.h
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKLoRaBleSettingsPageProtocol.h"

@class UIViewController;

NS_ASSUME_NONNULL_BEGIN

@interface MKMUBleSettingsModel : NSObject <MKLoRaBleSettingsPageProtocol>

@property (nonatomic, copy)NSString *advName;

/*
 0,   //RadioTxPower:-40dBm
 1,   //-20dBm
 2,   //-16dBm
 3,   //-12dBm
 4,    //-8dBm
 5,    //-4dBm
 6,       //0dBm
 7,       //3dBm
 8,       //4dBm
 
 */
@property (nonatomic, assign)NSInteger txPower;

@property (nonatomic, copy)NSString *interval;

@property (nonatomic, assign)BOOL beaconMode;

@property (nonatomic, copy)NSString *timeout;

@property (nonatomic, assign)BOOL needPassword;

/// Change Password 弹窗所需的控制器（weak 持有）
@property (nonatomic, weak)UIViewController *settingsController;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
