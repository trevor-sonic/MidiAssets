import XCTest
@testable import MidiAssets

final class MidiAssetsTests: XCTestCase {
    func testExample() {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct
        // results.
        XCTAssertEqual(MidiAssets().text, "Hello, World!")
    }

    static var allTests = [
        ("testExample", testExample),
    ]
}
