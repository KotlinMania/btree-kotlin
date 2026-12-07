#if canImport(Testing)
import Testing
import BTreeKotlin

@Suite("BTreeKotlin Swift Export Suite")
struct BTreeKotlinExportTests {
    @Test("Bridge route singletons maintain identity")
    func bridgeSingletons() {
        #expect(CopiedMapExtend.shared === CopiedMapExtend.shared)
        #expect(CopiedSetExtend.shared === CopiedSetExtend.shared)
        #expect(MutableMapIntoIter.shared === MutableMapIntoIter.shared)
        #expect(SharedMapIntoIter.shared === SharedMapIntoIter.shared)
        #expect(SharedSetIntoIter.shared === SharedSetIntoIter.shared)
    }
}
#elseif canImport(XCTest)
import XCTest
import BTreeKotlin

final class BTreeKotlinExportTests: XCTestCase {
    func testBridgeSingletons() {
        XCTAssertTrue(CopiedMapExtend.shared === CopiedMapExtend.shared)
        XCTAssertTrue(CopiedSetExtend.shared === CopiedSetExtend.shared)
        XCTAssertTrue(MutableMapIntoIter.shared === MutableMapIntoIter.shared)
        XCTAssertTrue(SharedMapIntoIter.shared === SharedMapIntoIter.shared)
        XCTAssertTrue(SharedSetIntoIter.shared === SharedSetIntoIter.shared)
    }
}
#endif
