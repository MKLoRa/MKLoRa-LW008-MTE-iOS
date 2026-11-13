//
//  MKMTEFilterBleFixProtocol.h
//  MKLoRaWAN-MTE
//
//  Created by aa on 2026/11/13.
//

#import "MKFilterBleFixProtocol.h"

NS_ASSUME_NONNULL_BEGIN

/// MTE 模块 BleFix 页面 Protocol，继承基础库 MKFilterBleFixProtocol。
/// MTE 硬件特有的扩展可以在这里追加。
@protocol MKMTEFilterBleFixProtocol <MKFilterBleFixProtocol>

@end

NS_ASSUME_NONNULL_END
