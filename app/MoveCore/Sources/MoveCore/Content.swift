import Foundation

/// Where an item sits in review. Only `verified` + approved items ship in release builds.
public enum ReviewStatus: String, Codable, Sendable {
    case needsSource = "needs_source"
    case draft
    case verified
}

public struct Source: Codable, Hashable, Sendable {
    public let title: String
    public let url: URL?
}

public struct Tip: Codable, Identifiable, Hashable, Sendable {
    public let id: String
    public let stage: String
    public let headline: String
    public let body: String
    public let why: String
    public let source: Source
    public let status: ReviewStatus
    public let approved: Bool
    public let verified: String?

    /// True only when the full official source was checked and a person approved the wording.
    public var isShippable: Bool { status == .verified && approved && verified != nil }
}

public struct ChecklistItem: Codable, Identifiable, Hashable, Sendable {
    public let id: String
    public let text: String
    public let tipId: String?
}

public struct Stage: Codable, Identifiable, Hashable, Sendable {
    public let id: String
    public let title: String
    public let summary: String
    public let checklist: [ChecklistItem]
}

/// A rule's numeric fields. Rules files mix numbers and words, so only what the engine needs is typed.
public struct Rule: Codable, Identifiable, Hashable, Sendable {
    public let id: String
    public let label: String
    public let status: ReviewStatus
    public let source: Source
    public let verified: String?
    public let number: Double?
    public let unit: String?
    public let cutoff: String?
    public let floor: Double?
    public let perLb: Double?
    public let max: Double?

    enum CodingKeys: String, CodingKey {
        case id, label, status, source, verified, value, unit, cutoff, floor, perLb, max
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(String.self, forKey: .id)
        label = try c.decode(String.self, forKey: .label)
        status = try c.decode(ReviewStatus.self, forKey: .status)
        source = try c.decode(Source.self, forKey: .source)
        verified = try c.decodeIfPresent(String.self, forKey: .verified)
        number = try? c.decodeIfPresent(Double.self, forKey: .value)
        unit = try c.decodeIfPresent(String.self, forKey: .unit)
        cutoff = try c.decodeIfPresent(String.self, forKey: .cutoff)
        floor = try c.decodeIfPresent(Double.self, forKey: .floor)
        perLb = try c.decodeIfPresent(Double.self, forKey: .perLb)
        max = try c.decodeIfPresent(Double.self, forKey: .max)
    }

    public func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(id, forKey: .id); try c.encode(label, forKey: .label)
        try c.encode(status, forKey: .status); try c.encode(source, forKey: .source)
        try c.encodeIfPresent(verified, forKey: .verified); try c.encodeIfPresent(number, forKey: .value)
        try c.encodeIfPresent(unit, forKey: .unit); try c.encodeIfPresent(cutoff, forKey: .cutoff)
        try c.encodeIfPresent(floor, forKey: .floor); try c.encodeIfPresent(perLb, forKey: .perLb)
        try c.encodeIfPresent(max, forKey: .max)
    }
}

public enum ContentError: Error, Equatable {
    case missingFile(String)
    case missingRule(String)
}

/// All rules, tips, and stages bundled with the app.
public struct ContentStore: Sendable {
    public let tips: [Tip]
    public let rules: [String: Rule]
    public let stages: [Stage]

    public init(tips: [Tip], rules: [Rule], stages: [Stage]) {
        self.tips = tips
        self.rules = Dictionary(uniqueKeysWithValues: rules.map { ($0.id, $0) })
        self.stages = stages
    }

    /// Loads the bundled content. `includeDrafts` is for internal builds only.
    public static func bundled(includeDrafts: Bool) throws -> ContentStore {
        try load(from: Bundle.module.url(forResource: "ContentData", withExtension: nil)!, includeDrafts: includeDrafts)
    }

    public static func load(from folder: URL, includeDrafts: Bool) throws -> ContentStore {
        struct TipsFile: Decodable { let tips: [Tip] }
        struct RulesFile: Decodable { let rules: [Rule] }
        struct StagesFile: Decodable { let stages: [Stage] }
        func read<T: Decodable>(_ name: String, as type: T.Type) throws -> T {
            let url = folder.appendingPathComponent(name)
            guard let data = try? Data(contentsOf: url) else { throw ContentError.missingFile(name) }
            return try JSONDecoder().decode(T.self, from: data)
        }
        let tips = try read("tips.json", as: TipsFile.self).tips
        let rules = try read("rules.json", as: RulesFile.self).rules
        let stages = try read("stages.json", as: StagesFile.self).stages
        return ContentStore(tips: includeDrafts ? tips : tips.filter(\.isShippable), rules: rules, stages: stages)
    }

    public func rule(_ id: String) throws -> Rule {
        guard let r = rules[id] else { throw ContentError.missingRule(id) }
        return r
    }

    /// Tips for a stage: tips tagged with the stage, plus any linked from its checklist.
    public func tips(for stage: Stage) -> [Tip] {
        let linked = Set(stage.checklist.compactMap(\.tipId))
        return tips.filter { $0.stage == stage.id || linked.contains($0.id) }
    }

    public func tip(id: String?) -> Tip? {
        guard let id else { return nil }
        return tips.first { $0.id == id }
    }
}
