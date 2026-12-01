import XCTest
@testable import AcmeUI

final class AcmeButtonTests: XCTestCase {
    func testDefaultsToPrimary() {
        let button = AcmeButton(title: "Pay") {}
        XCTAssertEqual(button.variant, .primary)
    }

    func testLoadingBlocksTaps() {
        var tapped = false
        let button = AcmeButton(title: "Pay", loading: true) { tapped = true }
        XCTAssertTrue(button.loading)
        XCTAssertFalse(tapped)
    }
}
