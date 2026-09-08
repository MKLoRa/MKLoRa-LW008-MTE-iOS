//
//  MKMUDevEUICell.h
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2026/9/8.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKMUDevEUICellModel : NSObject

@property (nonatomic, copy)NSString *devEUI;

@end

@interface MKMUDevEUICell : MKBaseCell

@property (nonatomic, strong)MKMUDevEUICellModel *dataModel;

+ (MKMUDevEUICell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
