public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentSpan: Hashable, Sendable, JSON.Coded {
        public var datasetId: String
        public var duration: Int64
        public var name: String
        public var projectId: String
        public var spanId: String
        public var startNs: Int64
        public var status: Datadog.LLMObsExperimentSpan.Status
        public var traceId: String
        public var meta: Datadog.LLMObsExperimentSpanMeta?
        public var tags: [String]?

        public init(
            datasetId: String,
            duration: Int64,
            name: String,
            projectId: String,
            spanId: String,
            startNs: Int64,
            status: Datadog.LLMObsExperimentSpan.Status,
            traceId: String,
            meta: Datadog.LLMObsExperimentSpanMeta? = nil,
            tags: [String]? = nil
        ) {
            self.datasetId = datasetId
            self.duration = duration
            self.name = name
            self.projectId = projectId
            self.spanId = spanId
            self.startNs = startNs
            self.status = status
            self.traceId = traceId
            self.meta = meta
            self.tags = tags
        }
    }
}

extension Datadog.LLMObsExperimentSpan.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsExperimentSpan {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case error
        case other(String)
    }
}
