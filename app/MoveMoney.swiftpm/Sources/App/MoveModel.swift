import Foundation
import Observation
import MoveCore

enum MoveType: String, Codable, CaseIterable, Identifiable {
    case movers, ppm, both
    var id: String { rawValue }
    var title: String {
        switch self {
        case .movers: "Government movers"
        case .ppm: "I'm moving myself (PPM)"
        case .both: "Both (partial PPM)"
        }
    }
    var detail: String {
        switch self {
        case .movers: "A moving company packs and ships everything."
        case .ppm: "You move your things and get paid for the weight."
        case .both: "Movers take most of it; you move the rest."
        }
    }
}

struct MoveSetup: Codable, Equatable {
    var type: MoveType
    var pickup: Date
    var delivery: Date?
}

@Observable
final class MoveModel {
    let content: ContentStore
    var setup: MoveSetup? { didSet { save() } }
    var completed: Set<String> { didSet { save() } }

    private let defaults = UserDefaults.standard

    init() {
        #if DEBUG
        let drafts = true   // internal builds show draft tips, clearly labeled
        #else
        let drafts = false  // release builds ship only verified + approved tips
        #endif
        content = (try? ContentStore.bundled(includeDrafts: drafts)) ?? ContentStore(tips: [], rules: [], stages: [])
        setup = defaults.data(forKey: "setup").flatMap { try? JSONDecoder().decode(MoveSetup.self, from: $0) }
        completed = Set(defaults.stringArray(forKey: "completed") ?? [])
    }

    private func save() {
        defaults.set(try? JSONEncoder().encode(setup), forKey: "setup")
        defaults.set(Array(completed), forKey: "completed")
    }

    var stages: [Stage] {
        guard let type = setup?.type else { return content.stages }
        let moverOnly: Set<String> = ["survey", "pickup", "transit", "delivery", "claim", "inconvenience"]
        switch type {
        case .movers: return content.stages.filter { $0.id != "ppm" }
        case .ppm: return content.stages.filter { !moverOnly.contains($0.id) }
        case .both: return content.stages
        }
    }

    func doneCount(_ stage: Stage) -> Int { stage.checklist.filter { completed.contains($0.id) }.count }
    func isDone(_ stage: Stage) -> Bool { doneCount(stage) == stage.checklist.count }

    var nextStage: Stage? { stages.first { !isDone($0) } }
    var nextItem: ChecklistItem? { nextStage?.checklist.first { !completed.contains($0.id) } }

    func toggle(_ item: ChecklistItem) {
        if completed.contains(item.id) { completed.remove(item.id) } else { completed.insert(item.id) }
    }

    var deadlines: [Deadline] {
        guard let s = setup, let delivery = s.delivery else { return [] }
        return (try? DeadlineEngine.claimDeadlines(pickup: s.pickup, delivery: delivery, rules: content)) ?? []
    }

    func reset() { setup = nil; completed = [] }

    /// DatePicker gives a local date; store it as a plain calendar day.
    static func day(from local: Date) -> Date {
        let c = Calendar.current.dateComponents([.year, .month, .day], from: local)
        return Day.make(c.year!, c.month!, c.day!)
    }

    /// Convert a stored plain day back to a local date for display and pickers.
    static func local(from day: Date) -> Date {
        let c = Day.calendar.dateComponents([.year, .month, .day], from: day)
        return Calendar.current.date(from: c)!
    }
}
