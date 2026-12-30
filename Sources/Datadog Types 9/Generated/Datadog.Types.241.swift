public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppPipelineEventStage: Hashable, Sendable, JSON.Coded {
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public let level: Datadog.CIAppPipelineEventStage.Level
        public var name: String
        public var pipelineName: String
        public var pipelineUniqueId: String
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Datadog.CIAppPipelineEventStage.Status
        public var dependencies: [String]?
        public var error: Datadog.CIAppCIError?
        public var git: Datadog.CIAppGitInfo?
        public var metrics: [String]?
        public var node: Datadog.CIAppHostInfo?
        public var parameters: [String: String]?
        public var queueTime: Int64?
        public var tags: [String]?

        public init(
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            name: String,
            pipelineName: String,
            pipelineUniqueId: String,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Datadog.CIAppPipelineEventStage.Status,
            dependencies: [String]? = nil,
            error: Datadog.CIAppCIError? = nil,
            git: Datadog.CIAppGitInfo? = nil,
            metrics: [String]? = nil,
            node: Datadog.CIAppHostInfo? = nil,
            parameters: [String: String]? = nil,
            queueTime: Int64? = nil,
            tags: [String]? = nil
        ) {
            self.end = end
            self.id = id
            self.name = name
            self.pipelineName = pipelineName
            self.pipelineUniqueId = pipelineUniqueId
            self.start = start
            self.status = status
            self.dependencies = dependencies
            self.error = error
            self.git = git
            self.metrics = metrics
            self.node = node
            self.parameters = parameters
            self.queueTime = queueTime
            self.tags = tags
            self.level = .stage
        }

        private init(
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            level: Datadog.CIAppPipelineEventStage.Level,
            name: String,
            pipelineName: String,
            pipelineUniqueId: String,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Datadog.CIAppPipelineEventStage.Status,
            dependencies: [String]?,
            error: Datadog.CIAppCIError?,
            git: Datadog.CIAppGitInfo?,
            metrics: [String]?,
            node: Datadog.CIAppHostInfo?,
            parameters: [String: String]?,
            queueTime: Int64?,
            tags: [String]?
        ) {
            self.end = end
            self.id = id
            self.level = level
            self.name = name
            self.pipelineName = pipelineName
            self.pipelineUniqueId = pipelineUniqueId
            self.start = start
            self.status = status
            self.dependencies = dependencies
            self.error = error
            self.git = git
            self.metrics = metrics
            self.node = node
            self.parameters = parameters
            self.queueTime = queueTime
            self.tags = tags
        }
    }
}

extension Datadog.CIAppPipelineEventStage.Level {
    public var description: String { rawValue }
}

extension Datadog.CIAppPipelineEventStage.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "error": .error
            case "canceled": .canceled
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .error: "error"
        case .canceled: "canceled"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension Datadog.CIAppPipelineEventStage {
    public enum Level: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stage
    }
}

extension Datadog.CIAppPipelineEventStage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case canceled
        case skipped
        case other(String)
    }
}
