public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthIssueAttributes: Hashable, Sendable, JSON.Coded {
        public var issueName: String
        public var issueType: String
        public var resourceId: String
        public var resourceKind: Datadog.AgentHealthIssueAttributes.ResourceKind
        public var severity: Datadog.AgentHealthIssueAttributes.Severity
        public var state: String
        public var category: String?
        public var description: String?
        public var extra: JSON?
        public var firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var remediation: Datadog.AgentHealthRemediation?
        public var resourceType: String?
        public var tags: [String]?
        public var title: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            issueName: String,
            issueType: String,
            resourceId: String,
            resourceKind: Datadog.AgentHealthIssueAttributes.ResourceKind,
            severity: Datadog.AgentHealthIssueAttributes.Severity,
            state: String,
            category: String? = nil,
            description: String? = nil,
            extra: JSON? = nil,
            firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            remediation: Datadog.AgentHealthRemediation? = nil,
            resourceType: String? = nil,
            tags: [String]? = nil,
            title: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.issueName = issueName
            self.issueType = issueType
            self.resourceId = resourceId
            self.resourceKind = resourceKind
            self.severity = severity
            self.state = state
            self.category = category
            self.description = description
            self.extra = extra
            self.firstSeenAt = firstSeenAt
            self.remediation = remediation
            self.resourceType = resourceType
            self.tags = tags
            self.title = title
            self.updatedAt = updatedAt
        }
    }
}

extension Datadog.AgentHealthIssueAttributes.ResourceKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "deployment": .deployment
            case "cluster": .cluster
            case "cluster_agent": .clusterAgent
            case "ccr": .ccr
            case "operator": .`operator`
            case "otel": .otel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .deployment: "deployment"
        case .cluster: "cluster"
        case .clusterAgent: "cluster_agent"
        case .ccr: "ccr"
        case .`operator`: "operator"
        case .otel: "otel"
        case .other(let value): value
        }
    }
}

extension Datadog.AgentHealthIssueAttributes.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.AgentHealthIssueAttributes {
    public enum ResourceKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case deployment
        case cluster
        case clusterAgent
        case ccr
        case `operator`
        case otel
        case other(String)
    }
}

extension Datadog.AgentHealthIssueAttributes {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case unknown
        case other(String)
    }
}
