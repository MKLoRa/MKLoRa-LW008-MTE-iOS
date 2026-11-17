//
//  MKMUAboutController.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKMUAboutController.h"

#import "MKMacroDefines.h"

#import "MKMUAboutModel.h"

@implementation MKMUAboutController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKMUAboutModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override

- (UIImage *)aboutIconImage {
    return LOADICON(@"MKLoRaWAN-MTE", @"MKMUAboutController", @"mu_aboutIcon.png");
}

- (UIImage *)bottomIconImage {
    return LOADICON(@"MKLoRaWAN-MTE", @"MKMUAboutController", @"mu_aboutBottomIcon.png");
}

@end
