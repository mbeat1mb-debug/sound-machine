import Foundation

/// Plain calendar dates (no time of day), always computed in UTC so results never shift by time zone.
public enum Day {
    public static let calendar: Calendar = {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = TimeZone(identifier: "UTC")!
        return c
    }()

    public static func make(_ y: Int, _ m: Int, _ d: Int) -> Date {
        calendar.date(from: DateComponents(year: y, month: m, day: d))!
    }

    public static func parse(_ iso: String) -> Date? {
        let p = iso.split(separator: "-").compactMap { Int($0) }
        guard p.count == 3 else { return nil }
        return make(p[0], p[1], p[2])
    }

    public static func add(_ value: Int, _ component: Calendar.Component, to date: Date) -> Date {
        calendar.date(byAdding: component, value: value, to: date)!
    }

    public static func daysBetween(_ a: Date, _ b: Date) -> Int {
        calendar.dateComponents([.day], from: calendar.startOfDay(for: a), to: calendar.startOfDay(for: b)).day!
    }
}

public struct Deadline: Identifiable, Hashable, Sendable {
    public let id: String
    public let title: String
    public let due: Date
    public let note: String?
    public let ruleStatus: ReviewStatus
}

public enum DeadlineEngine {
    /// Claim deadlines from the shipment's pickup and delivery dates.
    /// Where official sources disagree on which date starts the clock, the earlier deadline wins.
    public static func claimDeadlines(pickup: Date, delivery: Date, rules: ContentStore) throws -> [Deadline] {
        let notice = try rules.rule("claim.notice.days")
        let before = try rules.rule("claim.itemized.months.before")
        let after = try rules.rule("claim.itemized.months.after")
        let mco = try rules.rule("claim.mco.transfer.years")

        let cutoff = Day.parse(after.cutoff ?? "") ?? Day.make(2026, 5, 15)
        let itemizedRule = pickup >= cutoff ? after : before
        let months = Int(itemizedRule.number ?? 9)
        let itemized = min(Day.add(months, .month, to: pickup), Day.add(months, .month, to: delivery))

        return [
            Deadline(id: "notice", title: "Notify the mover of loss or damage",
                     due: Day.add(Int(notice.number ?? 180), .day, to: delivery),
                     note: "Keeps Full Replacement Value.", ruleStatus: notice.status),
            Deadline(id: "itemized", title: "File your itemized claim",
                     due: itemized,
                     note: "Sources differ on pickup vs delivery date; this uses the earlier one.",
                     ruleStatus: itemizedRule.status),
            Deadline(id: "mco", title: "Transfer a disputed claim to the claims office",
                     due: Day.add(Int(mco.number ?? 2), .year, to: delivery),
                     note: nil, ruleStatus: mco.status),
        ]
    }
}

public enum Coverage {
    /// Mover's maximum liability: the greater of a floor or a per-pound amount, up to a maximum.
    public static func moverLiabilityCap(weightLb: Double, rule: Rule) -> Double {
        let floor = rule.floor ?? 10_000, perLb = rule.perLb ?? 6, cap = rule.max ?? 75_000
        return Swift.min(Swift.max(floor, perLb * weightLb), cap)
    }

    public struct HighValueCheck: Equatable, Sendable {
        public let dollarsPerPound: Double
        public let needsHighValueListing: Bool
        /// Most the mover pays if the item is NOT on the high-value inventory.
        public let payoutIfUnlisted: Double
    }

    public static func highValue(valueUSD: Double, weightLb: Double, rule: Rule) -> HighValueCheck {
        let limit = rule.number ?? 100
        let perLb = weightLb > 0 ? valueUSD / weightLb : .infinity
        return HighValueCheck(dollarsPerPound: perLb,
                              needsHighValueListing: perLb > limit,
                              payoutIfUnlisted: Swift.min(valueUSD, limit * weightLb))
    }
}
