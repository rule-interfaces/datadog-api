public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentMetric: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var metricType: Datadog.LLMObsExperimentMetric.MetricType
        public var spanId: String
        public var timestampMs: Int64
        public var assessment: Datadog.LLMObsExperimentMetric.Assessment?
        public var booleanValue: Bool?
        public var categoricalValue: String?
        public var error: Datadog.LLMObsExperimentMetricError?
        public var higherIsBetter: Bool?
        public var jsonValue: JSON?
        public var metadata: JSON?
        public var reasoning: String?
        public var scoreValue: Double?
        public var tags: [String]?

        public init(
            label: String,
            metricType: Datadog.LLMObsExperimentMetric.MetricType,
            spanId: String,
            timestampMs: Int64,
            assessment: Datadog.LLMObsExperimentMetric.Assessment? = nil,
            booleanValue: Bool? = nil,
            categoricalValue: String? = nil,
            error: Datadog.LLMObsExperimentMetricError? = nil,
            higherIsBetter: Bool? = nil,
            jsonValue: JSON? = nil,
            metadata: JSON? = nil,
            reasoning: String? = nil,
            scoreValue: Double? = nil,
            tags: [String]? = nil
        ) {
            self.label = label
            self.metricType = metricType
            self.spanId = spanId
            self.timestampMs = timestampMs
            self.assessment = assessment
            self.booleanValue = booleanValue
            self.categoricalValue = categoricalValue
            self.error = error
            self.higherIsBetter = higherIsBetter
            self.jsonValue = jsonValue
            self.metadata = metadata
            self.reasoning = reasoning
            self.scoreValue = scoreValue
            self.tags = tags
        }
    }
}

extension Datadog.LLMObsExperimentMetric.Assessment {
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

extension Datadog.LLMObsExperimentMetric.MetricType {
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

extension Datadog.LLMObsExperimentMetric {
    public enum Assessment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case other(String)
    }
}

extension Datadog.LLMObsExperimentMetric {
    public enum MetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case score
        case categorical
        case boolean
        case json
        case other(String)
    }
}
