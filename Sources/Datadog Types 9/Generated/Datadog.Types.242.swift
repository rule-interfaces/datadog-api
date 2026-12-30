public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppPipelineEventStep: Hashable, Sendable, JSON.Coded {
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public let level: Datadog.CIAppPipelineEventStep.Level
        public var name: String
        public var pipelineName: String
        public var pipelineUniqueId: String
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Datadog.CIAppPipelineEventStep.Status
        public var error: Datadog.CIAppCIError?
        public var git: Datadog.CIAppGitInfo?
        public var jobId: String?
        public var jobName: String?
        public var metrics: [String]?
        public var node: Datadog.CIAppHostInfo?
        public var parameters: [String: String]?
        public var stageId: String?
        public var stageName: String?
        public var tags: [String]?
        public var url: String?

        @inline(never)
        public init(
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            name: String,
            pipelineName: String,
            pipelineUniqueId: String,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Datadog.CIAppPipelineEventStep.Status,
            error: Datadog.CIAppCIError? = nil,
            git: Datadog.CIAppGitInfo? = nil,
            jobId: String? = nil,
            jobName: String? = nil,
            metrics: [String]? = nil,
            node: Datadog.CIAppHostInfo? = nil,
            parameters: [String: String]? = nil,
            stageId: String? = nil,
            stageName: String? = nil,
            tags: [String]? = nil,
            url: String? = nil
        ) {
            self.end = end
            self.id = id
            self.name = name
            self.pipelineName = pipelineName
            self.pipelineUniqueId = pipelineUniqueId
            self.start = start
            self.status = status
            self.error = error
            self.git = git
            self.jobId = jobId
            self.jobName = jobName
            self.metrics = metrics
            self.node = node
            self.parameters = parameters
            self.stageId = stageId
            self.stageName = stageName
            self.tags = tags
            self.url = url
            self.level = .step
        }

        private init(
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            level: Datadog.CIAppPipelineEventStep.Level,
            name: String,
            pipelineName: String,
            pipelineUniqueId: String,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Datadog.CIAppPipelineEventStep.Status,
            error: Datadog.CIAppCIError?,
            git: Datadog.CIAppGitInfo?,
            jobId: String?,
            jobName: String?,
            metrics: [String]?,
            node: Datadog.CIAppHostInfo?,
            parameters: [String: String]?,
            stageId: String?,
            stageName: String?,
            tags: [String]?,
            url: String?
        ) {
            self.end = end
            self.id = id
            self.level = level
            self.name = name
            self.pipelineName = pipelineName
            self.pipelineUniqueId = pipelineUniqueId
            self.start = start
            self.status = status
            self.error = error
            self.git = git
            self.jobId = jobId
            self.jobName = jobName
            self.metrics = metrics
            self.node = node
            self.parameters = parameters
            self.stageId = stageId
            self.stageName = stageName
            self.tags = tags
            self.url = url
        }
    }
}

extension Datadog.CIAppPipelineEventStep.Level {
    public var description: String { rawValue }
}

extension Datadog.CIAppPipelineEventStep.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Datadog.CIAppPipelineEventStep {
    public enum Level: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case step
    }
}

extension Datadog.CIAppPipelineEventStep {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case other(String)
    }
}
