//
//  MKMUDatabaseManager.m
//

#import "MKMUDatabaseManager.h"

@implementation MKMUDatabaseManager

+ (NSString *)databaseName {
    return @"LoRaWANMTDB";
}

+ (NSString *)tableName {
    return @"LoRaWANMTTable";
}

@end
