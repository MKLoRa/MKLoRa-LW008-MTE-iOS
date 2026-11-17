#import <Foundation/Foundation.h>
#import "MKLoRaDownlinkPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKMUDownlinkModel : NSObject<MKLoRaDownlinkPageProtocol>

@property (nonatomic, assign)NSInteger positioningStrategy;

@end

NS_ASSUME_NONNULL_END
