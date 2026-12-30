public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetailedFindingAttributes: Hashable, Sendable, JSON.Coded {
        public var evaluation: Datadog.DetailedFindingAttributes.Evaluation?
        public var evaluationChangedAt: Int64?
        public var message: String?
        public var mute: Datadog.FindingMute?
        public var resource: String?
        public var resourceConfiguration: JSON?
        public var resourceDiscoveryDate: Int64?
        public var resourceType: String?
        public var rule: Datadog.FindingRule?
        public var status: Datadog.DetailedFindingAttributes.Status?
        public var tags: [String]?

        public init(
            evaluation: Datadog.DetailedFindingAttributes.Evaluation? = nil,
            evaluationChangedAt: Int64? = nil,
            message: String? = nil,
            mute: Datadog.FindingMute? = nil,
            resource: String? = nil,
            resourceConfiguration: JSON? = nil,
            resourceDiscoveryDate: Int64? = nil,
            resourceType: String? = nil,
            rule: Datadog.FindingRule? = nil,
            status: Datadog.DetailedFindingAttributes.Status? = nil,
            tags: [String]? = nil
        ) {
            self.evaluation = evaluation
            self.evaluationChangedAt = evaluationChangedAt
            self.message = message
            self.mute = mute
            self.resource = resource
            self.resourceConfiguration = resourceConfiguration
            self.resourceDiscoveryDate = resourceDiscoveryDate
            self.resourceType = resourceType
            self.rule = rule
            self.status = status
            self.tags = tags
        }
    }
}

extension Datadog.DetailedFindingAttributes.Evaluation {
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

extension Datadog.DetailedFindingAttributes.Status {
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

extension Datadog.DetailedFindingAttributes {
    public enum Evaluation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case other(String)
    }
}

extension Datadog.DetailedFindingAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
        case other(String)
    }
}
