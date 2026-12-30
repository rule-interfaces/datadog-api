public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityRiskContributor: Hashable, Sendable, JSON.Coded {
        public var custom: Datadog.EntityRiskContributorCustom
        public var lastSeenAt: Int64
        public var severity: Datadog.EntityRiskContributor.Severity
        public var type: Datadog.EntityRiskContributor.TypeValue
        public var findingId: String?
        public var ruleId: String?
        public var ruleName: String?
        public var signalIds: [String]?

        public init(
            custom: Datadog.EntityRiskContributorCustom,
            lastSeenAt: Int64,
            severity: Datadog.EntityRiskContributor.Severity,
            type: Datadog.EntityRiskContributor.TypeValue,
            findingId: String? = nil,
            ruleId: String? = nil,
            ruleName: String? = nil,
            signalIds: [String]? = nil
        ) {
            self.custom = custom
            self.lastSeenAt = lastSeenAt
            self.severity = severity
            self.type = type
            self.findingId = findingId
            self.ruleId = ruleId
            self.ruleName = ruleName
            self.signalIds = signalIds
        }
    }
}

extension Datadog.EntityRiskContributor.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "info": .info
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "critical"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .info: "info"
        case .other(let value): value
        }
    }
}

extension Datadog.EntityRiskContributor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "detection_rule": .detectionRule
            case "misconfiguration": .misconfiguration
            case "identity_risk": .identityRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .detectionRule: "detection_rule"
        case .misconfiguration: "misconfiguration"
        case .identityRisk: "identity_risk"
        case .other(let value): value
        }
    }
}

extension Datadog.EntityRiskContributor {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}

extension Datadog.EntityRiskContributor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case detectionRule
        case misconfiguration
        case identityRisk
        case other(String)
    }
}
