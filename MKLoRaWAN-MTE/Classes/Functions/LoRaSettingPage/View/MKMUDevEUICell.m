//
//  MKMUDevEUICell.m
//  MKLoRaWAN-MTE_Example
//
//  Created by aa on 2026/9/8.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKMUDevEUICell.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "NSString+MKAdd.h"
#import "UIView+MKAdd.h"

@implementation MKMUDevEUICellModel
@end

@interface MKMUDevEUICell ()

@property (nonatomic, strong)UILabel *msgLabel;

@end

@implementation MKMUDevEUICell

+ (MKMUDevEUICell *)initCellWithTableView:(UITableView *)tableView {
    MKMUDevEUICell *cell = [tableView dequeueReusableCellWithIdentifier:@"MKMUDevEUICellIdenty"];
    if (!cell) {
        cell = [[MKMUDevEUICell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"MKMUDevEUICellIdenty"];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self.contentView addSubview:self.msgLabel];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.msgLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.centerY.mas_equalTo(self.contentView.mas_centerY);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
}

#pragma mark - setter
- (void)setDataModel:(MKMUDevEUICellModel *)dataModel {
    _dataModel = nil;
    _dataModel = dataModel;
    if (!_dataModel || ![_dataModel isKindOfClass:MKMUDevEUICellModel.class]) {
        return;
    }
    self.msgLabel.text = [@"DevEUI:" stringByAppendingString:SafeStr(_dataModel.devEUI)];
}

#pragma mark - getter
- (UILabel *)msgLabel {
    if (!_msgLabel) {
        _msgLabel = [[UILabel alloc] init];
        _msgLabel.textColor = DEFAULT_TEXT_COLOR;
        _msgLabel.textAlignment = NSTextAlignmentLeft;
        _msgLabel.font = MKFont(15.f);
    }
    return _msgLabel;
}

@end
