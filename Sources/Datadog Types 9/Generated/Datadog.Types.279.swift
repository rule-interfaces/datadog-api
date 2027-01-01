public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppPipelineEventInProgressPipeline: Hashable, Sendable, JSON.Coded {
        public let level: Datadog.CIAppPipelineEventInProgressPipeline.Level
        public var name: String
        public var partialRetry: Bool
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let status: Datadog.CIAppPipelineEventInProgressPipeline.Status
        public var uniqueId: String
        public var url: String
        public var error: Datadog.CIAppCIError?
        public var git: Datadog.CIAppGitInfo?
        public var isManual: Bool?
        public var isResumed: Bool?
        public var metrics: [String]?
        public var node: Datadog.CIAppHostInfo?
        public var parameters: [String: String]?
        public var parentPipeline: Datadog.CIAppPipelineEventParentPipeline?
        public var pipelineId: String?
        public var previousAttempt: Datadog.CIAppPipelineEventPreviousPipeline?
        public var queueTime: Int64?
        public var tags: [String]?

        @inline(never)
        public init(
            name: String,
            partialRetry: Bool,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uniqueId: String,
            url: String,
            error: Datadog.CIAppCIError? = nil,
            git: Datadog.CIAppGitInfo? = nil,
            isManual: Bool? = nil,
            isResumed: Bool? = nil,
            metrics: [String]? = nil,
            node: Datadog.CIAppHostInfo? = nil,
            parameters: [String: String]? = nil,
            parentPipeline: Datadog.CIAppPipelineEventParentPipeline? = nil,
            pipelineId: String? = nil,
            previousAttempt: Datadog.CIAppPipelineEventPreviousPipeline? = nil,
            queueTime: Int64? = nil,
            tags: [String]? = nil
        ) {
            self.name = name
            self.partialRetry = partialRetry
            self.start = start
            self.uniqueId = uniqueId
            self.url = url
            self.error = error
            self.git = git
            self.isManual = isManual
            self.isResumed = isResumed
            self.metrics = metrics
            self.node = node
            self.parameters = parameters
            self.parentPipeline = parentPipeline
            self.pipelineId = pipelineId
            self.previousAttempt = previousAttempt
            self.queueTime = queueTime
            self.tags = tags
            self.level = .pipeline
            self.status = .running
        }

        private init(
            level: Datadog.CIAppPipelineEventInProgressPipeline.Level,
            name: String,
            partialRetry: Bool,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Datadog.CIAppPipelineEventInProgressPipeline.Status,
            uniqueId: String,
            url: String,
            error: Datadog.CIAppCIError?,
            git: Datadog.CIAppGitInfo?,
            isManual: Bool?,
            isResumed: Bool?,
            metrics: [String]?,
            node: Datadog.CIAppHostInfo?,
            parameters: [String: String]?,
            parentPipeline: Datadog.CIAppPipelineEventParentPipeline?,
            pipelineId: String?,
            previousAttempt: Datadog.CIAppPipelineEventPreviousPipeline?,
            queueTime: Int64?,
            tags: [String]?
        ) {
            self.level = level
            self.name = name
            self.partialRetry = partialRetry
            self.start = start
            self.status = status
            self.uniqueId = uniqueId
            self.url = url
            self.error = error
            self.git = git
            self.isManual = isManual
            self.isResumed = isResumed
            self.metrics = metrics
            self.node = node
            self.parameters = parameters
            self.parentPipeline = parentPipeline
            self.pipelineId = pipelineId
            self.previousAttempt = previousAttempt
            self.queueTime = queueTime
            self.tags = tags
        }
    }
}

extension Datadog.CIAppPipelineEventInProgressPipeline.Level {
    public var description: String { rawValue }
}

extension Datadog.CIAppPipelineEventInProgressPipeline.Status {
    public var description: String { rawValue }
}

extension Datadog.CIAppPipelineEventInProgressPipeline {
    public enum Level: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipeline
    }
}

extension Datadog.CIAppPipelineEventInProgressPipeline {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case running
    }
}
