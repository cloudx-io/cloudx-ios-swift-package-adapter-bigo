import CloudXBigoAdapter
import CloudXBigoAdapterPackage
import XCTest

final class CloudXBigoAdapterSwiftTests: XCTestCase {
    func testAdapterIsLinkedAndRegistered() {
        XCTAssertEqual(CLXBigoAdapterVersion, "6.2.0.0")
        XCTAssertNotNil(NSClassFromString("CLXBigoInitializer"))
    }
}
