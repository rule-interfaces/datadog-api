public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudConfigurationRuleCaseCreate: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.CloudConfigurationRuleCaseCreate.Status
        public var notifications: [String]?

        public init(status: Datadog.CloudConfigurationRuleCaseCreate.Status, notifications: [String]? = nil) {
            self.status = status
            self.notifications = notifications
        }
    }
}

extension Datadog.CloudConfigurationRuleCaseCreate.Status {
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

extension Datadog.CloudConfigurationRuleCaseCreate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}
