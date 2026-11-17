//
//  MKMUAxisSettingDataModel.h
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2021/5/27.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaAxisSettingPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKMUAxisSettingDataModel : NSObject<MKLoRaAxisSettingPageProtocol>

@property (nonatomic, copy)NSString *wakeupThreshold;

@property (nonatomic, copy)NSString *wakeupDuration;

@property (nonatomic, copy)NSString *motionThreshold;

@property (nonatomic, copy)NSString *motionDuration;

- (void)readWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
