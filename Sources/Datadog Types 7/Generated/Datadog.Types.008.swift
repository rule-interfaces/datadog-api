import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringThirdPartyRuleCase: Hashable, Sendable, JSON.Coded {
        @Named("customStatus")
        public var customStatus: Datadog.SecurityMonitoringThirdPartyRuleCase.CustomStatus?
        public var name: String?
        public var notifications: [String]?
        public var query: String?
        public var status: Datadog.SecurityMonitoringThirdPartyRuleCase.Status?

        public init(
            customStatus: Datadog.SecurityMonitoringThirdPartyRuleCase.CustomStatus? = nil,
            name: String? = nil,
            notifications: [String]? = nil,
            query: String? = nil,
            status: Datadog.SecurityMonitoringThirdPartyRuleCase.Status? = nil
        ) {
            self.customStatus = customStatus
            self.name = name
            self.notifications = notifications
            self.query = query
            self.status = status
        }
    }
}

extension Datadog.SecurityMonitoringThirdPartyRuleCase.CustomStatus {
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

extension Datadog.SecurityMonitoringThirdPartyRuleCase.Status {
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

extension Datadog.SecurityMonitoringThirdPartyRuleCase {
    public enum CustomStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}

extension Datadog.SecurityMonitoringThirdPartyRuleCase {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}
