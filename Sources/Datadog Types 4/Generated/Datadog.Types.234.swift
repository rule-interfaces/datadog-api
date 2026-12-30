public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentEvalMetricEvent: Hashable, Sendable, JSON.Coded {
        public var assessment: Datadog.LLMObsExperimentEvalMetricEvent.Assessment?
        public var booleanValue: Bool?
        public var categoricalValue: String?
        public var evalSourceType: String?
        public var higherIsBetter: Bool?
        public var id: String?
        public var jsonValue: JSON?
        public var label: String?
        public var metadata: JSON?
        public var metricSource: String?
        public var metricType: Datadog.LLMObsExperimentEvalMetricEvent.MetricType?
        public var reasoning: String?
        public var scoreValue: Double?
        public var spanId: String?
        public var tags: [String]?
        public var timestampMs: Int64?
        public var traceId: String?

        public init(
            assessment: Datadog.LLMObsExperimentEvalMetricEvent.Assessment? = nil,
            booleanValue: Bool? = nil,
            categoricalValue: String? = nil,
            evalSourceType: String? = nil,
            higherIsBetter: Bool? = nil,
            id: String? = nil,
            jsonValue: JSON? = nil,
            label: String? = nil,
            metadata: JSON? = nil,
            metricSource: String? = nil,
            metricType: Datadog.LLMObsExperimentEvalMetricEvent.MetricType? = nil,
            reasoning: String? = nil,
            scoreValue: Double? = nil,
            spanId: String? = nil,
            tags: [String]? = nil,
            timestampMs: Int64? = nil,
            traceId: String? = nil
        ) {
            self.assessment = assessment
            self.booleanValue = booleanValue
            self.categoricalValue = categoricalValue
            self.evalSourceType = evalSourceType
            self.higherIsBetter = higherIsBetter
            self.id = id
            self.jsonValue = jsonValue
            self.label = label
            self.metadata = metadata
            self.metricSource = metricSource
            self.metricType = metricType
            self.reasoning = reasoning
            self.scoreValue = scoreValue
            self.spanId = spanId
            self.tags = tags
            self.timestampMs = timestampMs
            self.traceId = traceId
        }
    }
}

extension Datadog.LLMObsExperimentEvalMetricEvent.Assessment {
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

extension Datadog.LLMObsExperimentEvalMetricEvent.MetricType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "score": .score
            case "categorical": .categorical
            case "boolean": .boolean
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .score: "score"
        case .categorical: "categorical"
        case .boolean: "boolean"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsExperimentEvalMetricEvent {
    public enum Assessment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case other(String)
    }
}

extension Datadog.LLMObsExperimentEvalMetricEvent {
    public enum MetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case score
        case categorical
        case boolean
        case json
        case other(String)
    }
}
