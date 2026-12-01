#import <CloudXBigoAdapter/CloudXBigoAdapter.h>

@interface CloudXBigoAdapterPackageLoader : NSObject
@end

@implementation CloudXBigoAdapterPackageLoader

+ (void)load {
    CloudXBigoAdapterRegister();
}

@end
