import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleCase: Hashable, Sendable, JSON.Coded {
        public var actions: [Datadog.SecurityMonitoringRuleCaseAction]?
        public var condition: String?
        @Named("customStatus")
        public var customStatus: Datadog.SecurityMonitoringRuleCase.CustomStatus?
        public var name: String?
        public var notifications: [String]?
        public var status: Datadog.SecurityMonitoringRuleCase.Status?

        public init(
            actions: [Datadog.SecurityMonitoringRuleCaseAction]? = nil,
            condition: String? = nil,
            customStatus: Datadog.SecurityMonitoringRuleCase.CustomStatus? = nil,
            name: String? = nil,
            notifications: [String]? = nil,
            status: Datadog.SecurityMonitoringRuleCase.Status? = nil
        ) {
            self.actions = actions
            self.condition = condition
            self.customStatus = customStatus
            self.name = name
            self.notifications = notifications
            self.status = status
        }
    }
}

extension Datadog.SecurityMonitoringRuleCase.CustomStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringRuleCase.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringRuleCase {
    public enum CustomStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}

extension Datadog.SecurityMonitoringRuleCase {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}
