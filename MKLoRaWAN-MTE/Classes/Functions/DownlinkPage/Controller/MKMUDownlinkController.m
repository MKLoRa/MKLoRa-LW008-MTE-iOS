//
//  MKMUDownlinkController.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKMUDownlinkController.h"

#import "MKMUInterface.h"
#import "MKMUInterface+MKMUConfig.h"

@interface MKMUDownlinkPageAdapter : NSObject <MKLoRaDownlinkPageProtocol>

@property (nonatomic, assign) NSInteger positioningStrategy;

@end

@implementation MKMUDownlinkPageAdapter

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKMUInterface mu_readDownlinkPositioningStrategyWithSucBlock:^(id  _Nonnull returnData) {
        self.positioningStrategy = [returnData[@"result"][@"strategy"] integerValue];
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKMUInterface mu_configDownlinkPositioningStrategy:self.positioningStrategy sucBlock:^{
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

@end

@implementation MKMUDownlinkController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMUDownlinkPageAdapter alloc] init];
    }
    return self;
}

@end
