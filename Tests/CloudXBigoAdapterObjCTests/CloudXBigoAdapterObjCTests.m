@import CloudXBigoAdapter;
@import CloudXBigoAdapterPackage;
@import XCTest;

@interface CloudXBigoAdapterObjCTests : XCTestCase
@end

@implementation CloudXBigoAdapterObjCTests

- (void)testAdapterIsLinkedAndRegistered {
    XCTAssertEqualObjects(CLXBigoAdapterVersion, @"6.2.0.0");
    XCTAssertNotNil(NSClassFromString(@"CLXBigoInitializer"));
}

@end
