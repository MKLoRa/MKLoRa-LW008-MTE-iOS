//
//  MKMULCGpsFixModel.h
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKLoRaLCGpsFixPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKMULCGpsFixModel : NSObject<MKLoRaLCGpsFixPageProtocol>

@property (nonatomic, copy)NSString *timeout;

@property (nonatomic, copy)NSString *pdop;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
