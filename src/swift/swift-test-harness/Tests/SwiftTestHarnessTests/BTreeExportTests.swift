#if canImport(Testing)
import Testing
import BTreeKotlin

@Suite("BTreeKotlin Swift Export Tests")
struct BTreeExportTests {
    @Test("RangeFull bounds and formatting")
    func testRangeFullBounds() throws {
        let full = RangeFull.shared
        #expect(full.startBound() === Bound.Unbounded.shared)
        #expect(full.endBound() === Bound.Unbounded.shared)
        #expect(full.fmt() == "..")
        #expect(full.toString() == "..")

        let bounds = intoBounds(full)
        #expect(bounds.first as? Bound === Bound.Unbounded.shared)
        #expect(bounds.second as? Bound === Bound.Unbounded.shared)
    }

    @Test("Bound variants and UnorderedKeyError")
    func testBoundAndErrorTypes() throws {
        let inc = Bound.Included(value: RangeFull.shared)
        let exc = Bound.Excluded(value: RangeFull.shared)
        #expect(inc.value as? RangeFull === RangeFull.shared)
        #expect(exc.value as? RangeFull === RangeFull.shared)
        #expect(inc != exc)
        #expect(Bound.Unbounded.shared === Bound.Unbounded.shared)

        let err = UnorderedKeyError()
        #expect(!err.toString().isEmpty)
    }

    @Test("OneSidedRangeBound enum cases, raw values, and descriptions")
    func testOneSidedRangeBoundCases() throws {
        #expect(OneSidedRangeBound.allCases.count == 3)
        #expect(OneSidedRangeBound.StartInclusive.rawValue == 0)
        #expect(OneSidedRangeBound.StartInclusive.description == "StartInclusive")
        #expect(OneSidedRangeBound.End.rawValue == 1)
        #expect(OneSidedRangeBound.End.description == "End")
        #expect(OneSidedRangeBound.EndInclusive.rawValue == 2)
        #expect(OneSidedRangeBound.EndInclusive.description == "EndInclusive")

        #expect(OneSidedRangeBound("StartInclusive") == .StartInclusive)
        #expect(OneSidedRangeBound("End") == .End)
        #expect(OneSidedRangeBound("EndInclusive") == .EndInclusive)
        #expect(OneSidedRangeBound("Unknown") == nil)

        #expect(OneSidedRangeBound(rawValue: 0) == .StartInclusive)
        #expect(OneSidedRangeBound(rawValue: 1) == .End)
        #expect(OneSidedRangeBound(rawValue: 2) == .EndInclusive)
        #expect(OneSidedRangeBound(rawValue: 99) == nil)
    }
}
#elseif canImport(XCTest)
import XCTest
import BTreeKotlin

final class BTreeExportTests: XCTestCase {
    func testRangeFullBounds() throws {
        let full = RangeFull.shared
        XCTAssertTrue(full.startBound() === Bound.Unbounded.shared)
        XCTAssertTrue(full.endBound() === Bound.Unbounded.shared)
        XCTAssertEqual(full.fmt(), "..")
        XCTAssertEqual(full.toString(), "..")

        let bounds = intoBounds(full)
        XCTAssertTrue((bounds.first as? Bound) === Bound.Unbounded.shared)
        XCTAssertTrue((bounds.second as? Bound) === Bound.Unbounded.shared)
    }

    func testBoundAndErrorTypes() throws {
        let inc = Bound.Included(value: RangeFull.shared)
        let exc = Bound.Excluded(value: RangeFull.shared)
        XCTAssertTrue((inc.value as? RangeFull) === RangeFull.shared)
        XCTAssertTrue((exc.value as? RangeFull) === RangeFull.shared)
        XCTAssertFalse(inc == exc)
        XCTAssertTrue(Bound.Unbounded.shared === Bound.Unbounded.shared)

        let err = UnorderedKeyError()
        XCTAssertFalse(err.toString().isEmpty)
    }

    func testOneSidedRangeBoundCases() throws {
        XCTAssertEqual(OneSidedRangeBound.allCases.count, 3)
        XCTAssertEqual(OneSidedRangeBound.StartInclusive.rawValue, 0)
        XCTAssertEqual(OneSidedRangeBound.StartInclusive.description, "StartInclusive")
        XCTAssertEqual(OneSidedRangeBound.End.rawValue, 1)
        XCTAssertEqual(OneSidedRangeBound.End.description, "End")
        XCTAssertEqual(OneSidedRangeBound.EndInclusive.rawValue, 2)
        XCTAssertEqual(OneSidedRangeBound.EndInclusive.description, "EndInclusive")

        XCTAssertEqual(OneSidedRangeBound("StartInclusive"), .StartInclusive)
        XCTAssertEqual(OneSidedRangeBound("End"), .End)
        XCTAssertEqual(OneSidedRangeBound("EndInclusive"), .EndInclusive)
        XCTAssertNil(OneSidedRangeBound("Unknown"))

        XCTAssertEqual(OneSidedRangeBound(rawValue: 0), .StartInclusive)
        XCTAssertEqual(OneSidedRangeBound(rawValue: 1), .End)
        XCTAssertEqual(OneSidedRangeBound(rawValue: 2), .EndInclusive)
        XCTAssertNil(OneSidedRangeBound(rawValue: 99))
    }
}
#endif
