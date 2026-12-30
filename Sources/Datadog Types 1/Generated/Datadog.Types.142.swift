public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveSearchCreateRehydration: Hashable, Sendable, JSON.Coded {
        public var maxRehydratedEvents: Int64
        public var retentionDays: Int64
        public var tier: Datadog.ArchiveSearchCreateRehydration.Tier

        public init(maxRehydratedEvents: Int64, retentionDays: Int64, tier: Datadog.ArchiveSearchCreateRehydration.Tier) {
            self.maxRehydratedEvents = maxRehydratedEvents
            self.retentionDays = retentionDays
            self.tier = tier
        }
    }
}

extension Datadog.ArchiveSearchCreateRehydration.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "flex": .flex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .flex: "flex"
        case .other(let value): value
        }
    }
}

extension Datadog.ArchiveSearchCreateRehydration {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case flex
        case other(String)
    }
}
