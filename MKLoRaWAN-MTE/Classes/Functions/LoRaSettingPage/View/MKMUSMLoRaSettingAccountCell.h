//
//  MKMUSMLoRaSettingAccountCell.h
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2026/9/8.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKMULoRaSettingAccountCellModel : NSObject

@property (nonatomic, copy)NSString *account;

@end

@protocol MKMULoRaSettingAccountCellDelegate <NSObject>

- (void)mu_loRaSettingAccountCell_logoutBtnPressed;

@end

@interface MKMULoRaSettingAccountCell : MKBaseCell

@property (nonatomic, strong)MKMULoRaSettingAccountCellModel *dataModel;

@property (nonatomic, weak)id <MKMULoRaSettingAccountCellDelegate>delegate;

+ (MKMULoRaSettingAccountCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
