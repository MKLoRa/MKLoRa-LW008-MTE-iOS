#import "MKMUUpdateModel.h"

#import "MKMUCentralManager.h"

@implementation MKMUUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKMUCentralManager shared].peripheral;
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_mu_startDfuProcessNotification";
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKMUCentralManager sharedDealloc];
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKMUCentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_mu_centralDeallocNotification" object:nil];
}

@end
