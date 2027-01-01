public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppPipelineEventInProgressJob: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let level: Datadog.CIAppPipelineEventInProgressJob.Level
        public var name: String
        public var pipelineName: String
        public var pipelineUniqueId: String
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let status: Datadog.CIAppPipelineEventInProgressJob.Status
        public var url: String
        public var dependencies: [String]?
        public var error: Datadog.CIAppCIError?
        public var git: Datadog.CIAppGitInfo?
        public var metrics: [String]?
        public var node: Datadog.CIAppHostInfo?
        public var parameters: [String: String]?
        public var queueTime: Int64?
        public var stageId: String?
        public var stageName: String?
        public var tags: [String]?

        public init(
            id: String,
            name: String,
            pipelineName: String,
            pipelineUniqueId: String,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: String,
            dependencies: [String]? = nil,
            error: Datadog.CIAppCIError? = nil,
            git: Datadog.CIAppGitInfo? = nil,
            metrics: [String]? = nil,
            node: Datadog.CIAppHostInfo? = nil,
            parameters: [String: String]? = nil,
            queueTime: Int64? = nil,
            stageId: String? = nil,
            stageName: String? = nil,
            tags: [String]? = nil
        ) {
            self.id = id
            self.name = name
            self.pipelineName = pipelineName
            self.pipelineUniqueId = pipelineUniqueId
            self.start = start
            self.url = url
            self.dependencies = dependencies
            self.error = error
            self.git = git
            self.metrics = metrics
            self.node = node
            self.parameters = parameters
            self.queueTime = queueTime
            self.stageId = stageId
            self.stageName = stageName
            self.tags = tags
            self.level = .job
            self.status = .running
        }

        private init(
            id: String,
            level: Datadog.CIAppPipelineEventInProgressJob.Level,
            name: String,
            pipelineName: String,
            pipelineUniqueId: String,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Datadog.CIAppPipelineEventInProgressJob.Status,
            url: String,
            dependencies: [String]?,
            error: Datadog.CIAppCIError?,
            git: Datadog.CIAppGitInfo?,
            metrics: [String]?,
            node: Datadog.CIAppHostInfo?,
            parameters: [String: String]?,
            queueTime: Int64?,
            stageId: String?,
            stageName: String?,
            tags: [String]?
        ) {
            self.id = id
            self.level = level
            self.name = name
            self.pipelineName = pipelineName
            self.pipelineUniqueId = pipelineUniqueId
            self.start = start
            self.status = status
            self.url = url
            self.dependencies = dependencies
            self.error = error
            self.git = git
            self.metrics = metrics
            self.node = node
            self.parameters = parameters
            self.queueTime = queueTime
            self.stageId = stageId
            self.stageName = stageName
            self.tags = tags
        }
    }
}

extension Datadog.CIAppPipelineEventInProgressJob.Level {
    public var description: String { rawValue }
}

extension Datadog.CIAppPipelineEventInProgressJob.Status {
    public var description: String { rawValue }
}

extension Datadog.CIAppPipelineEventInProgressJob {
    public enum Level: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case job
    }
}

extension Datadog.CIAppPipelineEventInProgressJob {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case running
    }
}
