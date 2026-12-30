public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingAttributes: Hashable, Sendable, JSON.Coded {
        public var datadogLink: String?
        public var description: String?
        public var evaluation: Datadog.FindingAttributes.Evaluation?
        public var evaluationChangedAt: Int64?
        public var externalId: String?
        public var mute: Datadog.FindingMute?
        public var resource: String?
        public var resourceDiscoveryDate: Int64?
        public var resourceType: String?
        public var rule: Datadog.FindingRule?
        public var status: Datadog.FindingAttributes.Status?
        public var tags: [String]?
        public var vulnerabilityType: Datadog.FindingAttributes.VulnerabilityType?

        public init(
            datadogLink: String? = nil,
            description: String? = nil,
            evaluation: Datadog.FindingAttributes.Evaluation? = nil,
            evaluationChangedAt: Int64? = nil,
            externalId: String? = nil,
            mute: Datadog.FindingMute? = nil,
            resource: String? = nil,
            resourceDiscoveryDate: Int64? = nil,
            resourceType: String? = nil,
            rule: Datadog.FindingRule? = nil,
            status: Datadog.FindingAttributes.Status? = nil,
            tags: [String]? = nil,
            vulnerabilityType: Datadog.FindingAttributes.VulnerabilityType? = nil
        ) {
            self.datadogLink = datadogLink
            self.description = description
            self.evaluation = evaluation
            self.evaluationChangedAt = evaluationChangedAt
            self.externalId = externalId
            self.mute = mute
            self.resource = resource
            self.resourceDiscoveryDate = resourceDiscoveryDate
            self.resourceType = resourceType
            self.rule = rule
            self.status = status
            self.tags = tags
            self.vulnerabilityType = vulnerabilityType
        }
    }
}

extension Datadog.FindingAttributes.Evaluation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "fail": .fail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "pass"
        case .fail: "fail"
        case .other(let value): value
        }
    }
}

extension Datadog.FindingAttributes.Status {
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

extension Datadog.FindingAttributes.VulnerabilityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "misconfiguration": .misconfiguration
            case "attack_path": .attackPath
            case "identity_risk": .identityRisk
            case "api_security": .apiSecurity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .misconfiguration: "misconfiguration"
        case .attackPath: "attack_path"
        case .identityRisk: "identity_risk"
        case .apiSecurity: "api_security"
        case .other(let value): value
        }
    }
}

extension Datadog.FindingAttributes {
    public enum Evaluation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case other(String)
    }
}

extension Datadog.FindingAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}

extension Datadog.FindingAttributes {
    public enum VulnerabilityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case misconfiguration
        case attackPath
        case identityRisk
        case apiSecurity
        case other(String)
    }
}
