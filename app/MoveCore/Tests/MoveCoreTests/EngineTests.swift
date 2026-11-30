import XCTest
@testable import MoveCore

final class EngineTests: XCTestCase {
    var content: ContentStore!
    override func setUpWithError() throws { content = try ContentStore.bundled(includeDrafts: true) }

    func testSpecAcceptanceDeadlines() throws {
        // SPEC acceptance test 3: pickup 2026-05-20, delivery 2026-06-10.
        let d = try DeadlineEngine.claimDeadlines(pickup: Day.make(2026, 5, 20), delivery: Day.make(2026, 6, 10), rules: content)
        XCTAssertEqual(d[0].due, Day.make(2026, 12, 7))   // 180 days after delivery
        XCTAssertEqual(d[1].due, Day.make(2027, 5, 20))   // 12 months, earlier of pickup/delivery
        XCTAssertEqual(d[2].due, Day.make(2028, 6, 10))   // 2 years after delivery
    }

    func testOlderShipmentUsesNineMonths() throws {
        let d = try DeadlineEngine.claimDeadlines(pickup: Day.make(2026, 5, 14), delivery: Day.make(2026, 6, 1), rules: content)
        XCTAssertEqual(d[1].due, Day.make(2027, 2, 14))
    }

    func testCutoffDayUsesTwelveMonths() throws {
        let d = try DeadlineEngine.claimDeadlines(pickup: Day.make(2026, 5, 15), delivery: Day.make(2026, 5, 30), rules: content)
        XCTAssertEqual(d[1].due, Day.make(2027, 5, 15))
    }

    func testLiabilityCap() throws {
        let r = try content.rule("liability.cap.current")
        XCTAssertEqual(Coverage.moverLiabilityCap(weightLb: 8_000, rule: r), 48_000)  // SPEC test 5
        XCTAssertEqual(Coverage.moverLiabilityCap(weightLb: 1_000, rule: r), 10_000)  // floor
        XCTAssertEqual(Coverage.moverLiabilityCap(weightLb: 20_000, rule: r), 75_000) // max
    }

    func testHighValueCamera() throws {
        // SPEC test 4: 5 lb, $1,500 item.
        let c = Coverage.highValue(valueUSD: 1_500, weightLb: 5, rule: try content.rule("highvalue.threshold"))
        XCTAssertEqual(c.dollarsPerPound, 300)
        XCTAssertTrue(c.needsHighValueListing)
        XCTAssertEqual(c.payoutIfUnlisted, 500)
    }

    func testOrdinaryItemNotFlagged() throws {
        let c = Coverage.highValue(valueUSD: 300, weightLb: 40, rule: try content.rule("highvalue.threshold"))
        XCTAssertFalse(c.needsHighValueListing)
        XCTAssertEqual(c.payoutIfUnlisted, 300)
    }
}
