public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSpanEvaluationMetricError: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var recommendedResolution: String?
        public var stack: String?
        public var type: String?

        public init(message: String? = nil, recommendedResolution: String? = nil, stack: String? = nil, type: String? = nil) {
            self.message = message
            self.recommendedResolution = recommendedResolution
            self.stack = stack
            self.type = type
        }
    }
}
