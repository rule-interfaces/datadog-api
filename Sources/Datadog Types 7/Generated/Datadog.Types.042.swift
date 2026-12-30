public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringCriticalAssetCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var ruleQuery: String
        public var severity: Datadog.SecurityMonitoringCriticalAssetCreateAttributes.Severity
        public var description: String?
        public var enabled: Bool?
        public var tags: [String]?

        public init(
            query: String,
            ruleQuery: String,
            severity: Datadog.SecurityMonitoringCriticalAssetCreateAttributes.Severity,
            description: String? = nil,
            enabled: Bool? = nil,
            tags: [String]? = nil
        ) {
            self.query = query
            self.ruleQuery = ruleQuery
            self.severity = severity
            self.description = description
            self.enabled = enabled
            self.tags = tags
        }
    }
}

extension Datadog.SecurityMonitoringCriticalAssetCreateAttributes.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "critical": .critical
            case "increase": .increase
            case "decrease": .decrease
            case "no-op": .noOp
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
        case .increase: "increase"
        case .decrease: "decrease"
        case .noOp: "no-op"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringCriticalAssetCreateAttributes {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case critical
        case increase
        case decrease
        case noOp
        case other(String)
    }
}
