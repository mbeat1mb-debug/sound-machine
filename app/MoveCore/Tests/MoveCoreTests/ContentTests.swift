import XCTest
@testable import MoveCore

final class ContentTests: XCTestCase {
    let repoContent = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        .deletingLastPathComponent().deletingLastPathComponent().appendingPathComponent("content")

    func testBundledCopyMatchesRepoContent() throws {
        let bundled = Bundle.module.url(forResource: "ContentData", withExtension: nil)!
        for f in ["tips.json", "rules.json", "stages.json"] {
            XCTAssertEqual(try Data(contentsOf: bundled.appendingPathComponent(f)),
                           try Data(contentsOf: repoContent.appendingPathComponent(f)),
                           "\(f) is out of sync — run scripts/sync-content.sh")
        }
    }

    func testTipStandard() throws {
        let store = try ContentStore.bundled(includeDrafts: true)
        let stageIDs = Set(store.stages.map(\.id))
        XCTAssertEqual(Set(store.tips.map(\.id)).count, store.tips.count, "duplicate tip ids")
        for t in store.tips {
            XCTAssertLessThanOrEqual(t.headline.split(separator: " ").count, 8, t.id)
            let sentences = t.body.split(whereSeparator: { ".!?".contains($0) }).filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
            XCTAssertLessThanOrEqual(sentences.count, 2, t.id)
            XCTAssertTrue(stageIDs.contains(t.stage), "unknown stage in \(t.id)")
            XCTAssertFalse(t.why.isEmpty, t.id)
        }
    }

    func testChecklistLinksResolve() throws {
        let store = try ContentStore.bundled(includeDrafts: true)
        for s in store.stages { for c in s.checklist where c.tipId != nil {
            XCTAssertNotNil(store.tip(id: c.tipId), "\(c.id) -> \(c.tipId!)")
        } }
    }

    func testReleaseShowsOnlyVerifiedApproved() throws {
        let store = try ContentStore.bundled(includeDrafts: false)
        XCTAssertTrue(store.tips.allSatisfy(\.isShippable))
    }
}
