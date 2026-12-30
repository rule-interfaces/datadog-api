public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSpanAttributes: Hashable, Sendable, JSON.Coded {
        public var duration: Double
        public var mlApp: String
        public var name: String
        public var spanId: String
        public var spanKind: String
        public var startNs: Int64
        public var status: String
        public var traceId: String
        public var evaluation: [String: Datadog.LLMObsSpanEvaluationMetric]?
        public var input: Datadog.LLMObsSpanIO?
        public var intent: String?
        public var metadata: JSON?
        public var metrics: [String: Double]?
        public var modelName: String?
        public var modelProvider: String?
        public var output: Datadog.LLMObsSpanIO?
        public var parentId: String?
        public var tags: [String]?
        public var toolDefinitions: [Datadog.LLMObsSpanToolDefinition]?

        public init(
            duration: Double,
            mlApp: String,
            name: String,
            spanId: String,
            spanKind: String,
            startNs: Int64,
            status: String,
            traceId: String,
            evaluation: [String: Datadog.LLMObsSpanEvaluationMetric]? = nil,
            input: Datadog.LLMObsSpanIO? = nil,
            intent: String? = nil,
            metadata: JSON? = nil,
            metrics: [String: Double]? = nil,
            modelName: String? = nil,
            modelProvider: String? = nil,
            output: Datadog.LLMObsSpanIO? = nil,
            parentId: String? = nil,
            tags: [String]? = nil,
            toolDefinitions: [Datadog.LLMObsSpanToolDefinition]? = nil
        ) {
            self.duration = duration
            self.mlApp = mlApp
            self.name = name
            self.spanId = spanId
            self.spanKind = spanKind
            self.startNs = startNs
            self.status = status
            self.traceId = traceId
            self.evaluation = evaluation
            self.input = input
            self.intent = intent
            self.metadata = metadata
            self.metrics = metrics
            self.modelName = modelName
            self.modelProvider = modelProvider
            self.output = output
            self.parentId = parentId
            self.tags = tags
            self.toolDefinitions = toolDefinitions
        }
    }
}
