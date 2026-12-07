#if canImport(Testing)
import Testing
import BTreeKotlin

@Suite("BTreeKotlin Swift Export Suite")
struct BTreeKotlinExportTests {
    @Test("Bridge route singletons maintain Kotlin equality")
    func bridgeSingletons() {
        #expect(CopiedMapExtend.shared == CopiedMapExtend.shared)
        #expect(CopiedSetExtend.shared == CopiedSetExtend.shared)
        #expect(MutableMapIntoIter.shared == MutableMapIntoIter.shared)
        #expect(SharedMapIntoIter.shared == SharedMapIntoIter.shared)
        #expect(SharedSetIntoIter.shared == SharedSetIntoIter.shared)
    }
}
#elseif canImport(XCTest)
import XCTest
import BTreeKotlin

final class BTreeKotlinExportTests: XCTestCase {
    func testBridgeSingletons() {
        XCTAssertEqual(CopiedMapExtend.shared, CopiedMapExtend.shared)
        XCTAssertEqual(CopiedSetExtend.shared, CopiedSetExtend.shared)
        XCTAssertEqual(MutableMapIntoIter.shared, MutableMapIntoIter.shared)
        XCTAssertEqual(SharedMapIntoIter.shared, SharedMapIntoIter.shared)
        XCTAssertEqual(SharedSetIntoIter.shared, SharedSetIntoIter.shared)
    }
}
#endif
