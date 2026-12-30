import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringThirdPartyRuleCaseCreate: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.SecurityMonitoringThirdPartyRuleCaseCreate.Status
        @Named("customStatus")
        public var customStatus: Datadog.SecurityMonitoringThirdPartyRuleCaseCreate.CustomStatus?
        public var name: String?
        public var notifications: [String]?
        public var query: String?

        public init(
            status: Datadog.SecurityMonitoringThirdPartyRuleCaseCreate.Status,
            customStatus: Datadog.SecurityMonitoringThirdPartyRuleCaseCreate.CustomStatus? = nil,
            name: String? = nil,
            notifications: [String]? = nil,
            query: String? = nil
        ) {
            self.status = status
            self.customStatus = customStatus
            self.name = name
            self.notifications = notifications
            self.query = query
        }
    }
}

extension Datadog.SecurityMonitoringThirdPartyRuleCaseCreate.CustomStatus {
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

extension Datadog.SecurityMonitoringThirdPartyRuleCaseCreate.Status {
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

extension Datadog.SecurityMonitoringThirdPartyRuleCaseCreate {
    public enum CustomStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}

extension Datadog.SecurityMonitoringThirdPartyRuleCaseCreate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}
