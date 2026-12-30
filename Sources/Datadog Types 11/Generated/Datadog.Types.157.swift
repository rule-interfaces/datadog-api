public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetScheduleV2Attributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var createdBy: String?
        public var isDefault: Bool?
        public var name: String?
        public var nextRun: String?
        public var notificationRule: Datadog.FleetScheduleV2NotificationRule?
        public var query: String?
        public var rule: Datadog.FleetScheduleV2RecurrenceRule?
        public var status: Datadog.FleetScheduleV2Attributes.Status?
        public var updatedAt: String?
        public var updatedBy: String?
        public var versionToLatest: Int64?

        public init(
            createdAt: String? = nil,
            createdBy: String? = nil,
            isDefault: Bool? = nil,
            name: String? = nil,
            nextRun: String? = nil,
            notificationRule: Datadog.FleetScheduleV2NotificationRule? = nil,
            query: String? = nil,
            rule: Datadog.FleetScheduleV2RecurrenceRule? = nil,
            status: Datadog.FleetScheduleV2Attributes.Status? = nil,
            updatedAt: String? = nil,
            updatedBy: String? = nil,
            versionToLatest: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.isDefault = isDefault
            self.name = name
            self.nextRun = nextRun
            self.notificationRule = notificationRule
            self.query = query
            self.rule = rule
            self.status = status
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.versionToLatest = versionToLatest
        }
    }
}

extension Datadog.FleetScheduleV2Attributes.Status {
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

extension Datadog.FleetScheduleV2Attributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
