public import Coder
public import Datadog_Types_1
public import Datadog_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabRunAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var descendantMatch: Bool
        public var description: String
        public var hasChildren: Bool
        public var isPinned: Bool
        public var metricSummaries: [Datadog.ModelLabMetricSummary]
        public var mlflowArtifactLocation: String
        public var name: String
        public var projectId: Int64
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Datadog.ModelLabRunAttributes.Status
        public var tags: [Datadog.ModelLabTag]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: Double?
        public var externalUrl: String?
        public var ownerId: String?
        public var params: [Datadog.ModelLabRunParam]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            descendantMatch: Bool,
            description: String,
            hasChildren: Bool,
            isPinned: Bool,
            metricSummaries: [Datadog.ModelLabMetricSummary],
            mlflowArtifactLocation: String,
            name: String,
            projectId: Int64,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Datadog.ModelLabRunAttributes.Status,
            tags: [Datadog.ModelLabTag],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: Double? = nil,
            externalUrl: String? = nil,
            ownerId: String? = nil,
            params: [Datadog.ModelLabRunParam]? = nil
        ) {
            self.createdAt = createdAt
            self.descendantMatch = descendantMatch
            self.description = description
            self.hasChildren = hasChildren
            self.isPinned = isPinned
            self.metricSummaries = metricSummaries
            self.mlflowArtifactLocation = mlflowArtifactLocation
            self.name = name
            self.projectId = projectId
            self.startedAt = startedAt
            self.status = status
            self.tags = tags
            self.updatedAt = updatedAt
            self.completedAt = completedAt
            self.deletedAt = deletedAt
            self.duration = duration
            self.externalUrl = externalUrl
            self.ownerId = ownerId
            self.params = params
        }
    }
}

extension Datadog.ModelLabRunAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "running": .running
            case "completed": .completed
            case "failed": .failed
            case "killed": .killed
            case "unresponsive": .unresponsive
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .running: "running"
        case .completed: "completed"
        case .failed: "failed"
        case .killed: "killed"
        case .unresponsive: "unresponsive"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Datadog.ModelLabRunAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case completed
        case failed
        case killed
        case unresponsive
        case paused
        case other(String)
    }
}
