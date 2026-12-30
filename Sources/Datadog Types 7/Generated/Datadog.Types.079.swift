public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SloReportCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var fromTs: Int64
        public var query: String
        public var toTs: Int64
        public var interval: Datadog.SloReportCreateRequestAttributes.Interval?
        public var timezone: String?

        public init(fromTs: Int64, query: String, toTs: Int64, interval: Datadog.SloReportCreateRequestAttributes.Interval? = nil, timezone: String? = nil) {
            self.fromTs = fromTs
            self.query = query
            self.toTs = toTs
            self.interval = interval
            self.timezone = timezone
        }
    }
}

extension Datadog.SloReportCreateRequestAttributes.Interval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension Datadog.SloReportCreateRequestAttributes {
    public enum Interval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}
