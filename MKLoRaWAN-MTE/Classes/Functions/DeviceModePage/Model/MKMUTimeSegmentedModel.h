//
//  MKMUTimeSegmentedModel.h
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/11/21.
//  Copyright © 2024 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKLoRaTimeSegmentedPageProtocol.h"

#import "MKMUSDKNormalDefines.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKMUTimeSegmentedTimePeriodModel : MKLoRaTimeSegmentedTimePeriodModel<mk_mu_timeSegmentedModeTimePeriodSettingProtocol>
- (void)updateWithModel:(MKLoRaTimeSegmentedTimePeriodModel *)model;
@end

@interface MKMUTimeSegmentedModel : NSObject<MKLoRaTimeSegmentedPageProtocol>

/// 最大可以添加的时间点个数，默认3
@property (nonatomic, assign)NSInteger maxPointList;

/*
 0:BLE
 1:GPS
 2:BLE+GPS
 3:BLE*GPS
 4:BLE&GPS
 */
@property (nonatomic, assign)NSInteger strategy;

@property (nonatomic, strong)NSArray <MKLoRaTimeSegmentedTimePeriodModel *>*pointList;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configData:(NSArray <MKLoRaTimeSegmentedTimePeriodModel *>*)pointList
          sucBlock:(void (^)(void))sucBlock
       failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
