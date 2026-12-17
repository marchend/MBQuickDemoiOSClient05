import XCTest
@testable import MBQuickDemo

final class MBQuickDemoTests: XCTestCase {
    /// Bootstrap proof-of-life: test target compiles + links against the
    /// app module. Real behavior tests belong in feature stories.
    func test_contentView_initializes() {
        _ = ContentView()
    }
}
