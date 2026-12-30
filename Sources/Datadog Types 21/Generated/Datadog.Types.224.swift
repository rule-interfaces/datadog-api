public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentSpanWithEvals: Hashable, Sendable, JSON.Coded {
        public var datasetRecordId: String?
        public var duration: Double?
        public var evalMetrics: [Datadog.LLMObsExperimentEvalMetricEvent]?
        public var id: String?
        public var meta: Datadog.LLMObsExperimentSpanMeta?
        public var metrics: [String: Double]?
        public var name: String?
        public var parentId: String?
        public var spanId: String?
        public var startNs: Int64?
        public var status: Datadog.LLMObsExperimentSpanWithEvals.Status?
        public var tags: [String]?
        public var traceId: String?

        public init(
            datasetRecordId: String? = nil,
            duration: Double? = nil,
            evalMetrics: [Datadog.LLMObsExperimentEvalMetricEvent]? = nil,
            id: String? = nil,
            meta: Datadog.LLMObsExperimentSpanMeta? = nil,
            metrics: [String: Double]? = nil,
            name: String? = nil,
            parentId: String? = nil,
            spanId: String? = nil,
            startNs: Int64? = nil,
            status: Datadog.LLMObsExperimentSpanWithEvals.Status? = nil,
            tags: [String]? = nil,
            traceId: String? = nil
        ) {
            self.datasetRecordId = datasetRecordId
            self.duration = duration
            self.evalMetrics = evalMetrics
            self.id = id
            self.meta = meta
            self.metrics = metrics
            self.name = name
            self.parentId = parentId
            self.spanId = spanId
            self.startNs = startNs
            self.status = status
            self.tags = tags
            self.traceId = traceId
        }
    }
}

extension Datadog.LLMObsExperimentSpanWithEvals.Status {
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

extension Datadog.LLMObsExperimentSpanWithEvals {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case error
        case other(String)
    }
}
