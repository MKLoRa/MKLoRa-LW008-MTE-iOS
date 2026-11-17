//
//  MKMUAboutModel.h
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaAboutPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKMUAboutModel : NSObject <MKLoRaAboutPageProtocol>

@property (nonatomic, copy) NSString *appName;

@property (nonatomic, copy) NSString *firmwareLabel;

@end

NS_ASSUME_NONNULL_END
