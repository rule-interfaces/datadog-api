public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringCriticalAssetAttributes: Hashable, Sendable, JSON.Coded {
        public var creationAuthorId: Int64?
        public var creationDate: Int64?
        public var creator: Datadog.SecurityMonitoringUser?
        public var description: String?
        public var editable: Bool?
        public var enabled: Bool?
        public var query: String?
        public var ruleQuery: String?
        public var severity: Datadog.SecurityMonitoringCriticalAssetAttributes.Severity?
        public var tags: [String]?
        public var updateAuthorId: Int64?
        public var updateDate: Int64?
        public var updater: Datadog.SecurityMonitoringUser?
        public var version: Int32?

        public init(
            creationAuthorId: Int64? = nil,
            creationDate: Int64? = nil,
            creator: Datadog.SecurityMonitoringUser? = nil,
            description: String? = nil,
            editable: Bool? = nil,
            enabled: Bool? = nil,
            query: String? = nil,
            ruleQuery: String? = nil,
            severity: Datadog.SecurityMonitoringCriticalAssetAttributes.Severity? = nil,
            tags: [String]? = nil,
            updateAuthorId: Int64? = nil,
            updateDate: Int64? = nil,
            updater: Datadog.SecurityMonitoringUser? = nil,
            version: Int32? = nil
        ) {
            self.creationAuthorId = creationAuthorId
            self.creationDate = creationDate
            self.creator = creator
            self.description = description
            self.editable = editable
            self.enabled = enabled
            self.query = query
            self.ruleQuery = ruleQuery
            self.severity = severity
            self.tags = tags
            self.updateAuthorId = updateAuthorId
            self.updateDate = updateDate
            self.updater = updater
            self.version = version
        }
    }
}

extension Datadog.SecurityMonitoringCriticalAssetAttributes.Severity {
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

extension Datadog.SecurityMonitoringCriticalAssetAttributes {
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
