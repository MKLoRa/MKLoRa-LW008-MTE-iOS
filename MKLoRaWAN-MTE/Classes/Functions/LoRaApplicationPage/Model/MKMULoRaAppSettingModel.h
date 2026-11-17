//
//  MKMULoRaAppSettingModel.h
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaApplicationPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKMULoRaAppSettingModel : NSObject<MKLoRaApplicationPageProtocol>

@property (nonatomic, copy)NSString *timeSyncInterval;

@property (nonatomic, copy)NSString *checkInterval;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
