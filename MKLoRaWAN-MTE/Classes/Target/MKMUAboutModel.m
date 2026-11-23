//
//  MKMUAboutModel.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKMUAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKMUAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW008-MTE";
        self.appVersionLabel = @"APP Version:1.0.2";
        self.firmwareLabel = @"FW Version:V1.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-MTE", @"MKMUAboutModel", @"mu_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-MTE", @"MKMUAboutModel", @"mu_aboutBottomIcon.png");
}

@end
