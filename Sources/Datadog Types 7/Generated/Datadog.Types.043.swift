public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringCriticalAssetUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabled: Bool?
        public var query: String?
        public var ruleQuery: String?
        public var severity: Datadog.SecurityMonitoringCriticalAssetUpdateAttributes.Severity?
        public var tags: [String]?
        public var version: Int32?

        public init(
            description: String? = nil,
            enabled: Bool? = nil,
            query: String? = nil,
            ruleQuery: String? = nil,
            severity: Datadog.SecurityMonitoringCriticalAssetUpdateAttributes.Severity? = nil,
            tags: [String]? = nil,
            version: Int32? = nil
        ) {
            self.description = description
            self.enabled = enabled
            self.query = query
            self.ruleQuery = ruleQuery
            self.severity = severity
            self.tags = tags
            self.version = version
        }
    }
}

extension Datadog.SecurityMonitoringCriticalAssetUpdateAttributes.Severity {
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

extension Datadog.SecurityMonitoringCriticalAssetUpdateAttributes {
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
