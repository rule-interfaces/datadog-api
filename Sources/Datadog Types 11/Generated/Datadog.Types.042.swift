public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetScheduleCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var query: String
        public var rule: Datadog.FleetScheduleRecurrenceRule
        public var status: Datadog.FleetScheduleCreateAttributes.Status?
        public var versionToLatest: Int64?

        public init(name: String, query: String, rule: Datadog.FleetScheduleRecurrenceRule, status: Datadog.FleetScheduleCreateAttributes.Status? = nil, versionToLatest: Int64? = nil) {
            self.name = name
            self.query = query
            self.rule = rule
            self.status = status
            self.versionToLatest = versionToLatest
        }
    }
}

extension Datadog.FleetScheduleCreateAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Datadog.FleetScheduleCreateAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
