public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetScheduleAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAtUnix: Int64?
        public var createdBy: String?
        public var name: String?
        public var query: String?
        public var rule: Datadog.FleetScheduleRecurrenceRule?
        public var status: Datadog.FleetScheduleAttributes.Status?
        public var updatedAtUnix: Int64?
        public var updatedBy: String?
        public var versionToLatest: Int64?

        public init(
            createdAtUnix: Int64? = nil,
            createdBy: String? = nil,
            name: String? = nil,
            query: String? = nil,
            rule: Datadog.FleetScheduleRecurrenceRule? = nil,
            status: Datadog.FleetScheduleAttributes.Status? = nil,
            updatedAtUnix: Int64? = nil,
            updatedBy: String? = nil,
            versionToLatest: Int64? = nil
        ) {
            self.createdAtUnix = createdAtUnix
            self.createdBy = createdBy
            self.name = name
            self.query = query
            self.rule = rule
            self.status = status
            self.updatedAtUnix = updatedAtUnix
            self.updatedBy = updatedBy
            self.versionToLatest = versionToLatest
        }
    }
}

extension Datadog.FleetScheduleAttributes.Status {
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

extension Datadog.FleetScheduleAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
