public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSpanEvaluationMetric: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var assessment: String?
        public var error: Datadog.LLMObsSpanEvaluationMetricError?
        public var evalMetricType: String?
        public var evalScope: String?
        public var evalVersion: String?
        public var higherIsBetter: Bool?
        public var llmOutput: String?
        public var metadata: JSON?
        public var reasoning: String?
        public var status: String?
        public var tags: [String]?
        public var value: JSON?

        public init(
            action: String? = nil,
            assessment: String? = nil,
            error: Datadog.LLMObsSpanEvaluationMetricError? = nil,
            evalMetricType: String? = nil,
            evalScope: String? = nil,
            evalVersion: String? = nil,
            higherIsBetter: Bool? = nil,
            llmOutput: String? = nil,
            metadata: JSON? = nil,
            reasoning: String? = nil,
            status: String? = nil,
            tags: [String]? = nil,
            value: JSON? = nil
        ) {
            self.action = action
            self.assessment = assessment
            self.error = error
            self.evalMetricType = evalMetricType
            self.evalScope = evalScope
            self.evalVersion = evalVersion
            self.higherIsBetter = higherIsBetter
            self.llmOutput = llmOutput
            self.metadata = metadata
            self.reasoning = reasoning
            self.status = status
            self.tags = tags
            self.value = value
        }
    }
}
