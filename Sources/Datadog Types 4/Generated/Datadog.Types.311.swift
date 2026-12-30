public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsClusteredPointRef: Hashable, Sendable, JSON.Coded {
        public var spanId: String
        public var duration: Double?
        public var estimatedTotalCost: Double?
        public var evaluation: JSON?
        public var inputTokens: Double?
        public var outputTokens: Double?
        public var status: String?
        public var totalTokens: Double?

        public init(
            spanId: String,
            duration: Double? = nil,
            estimatedTotalCost: Double? = nil,
            evaluation: JSON? = nil,
            inputTokens: Double? = nil,
            outputTokens: Double? = nil,
            status: String? = nil,
            totalTokens: Double? = nil
        ) {
            self.spanId = spanId
            self.duration = duration
            self.estimatedTotalCost = estimatedTotalCost
            self.evaluation = evaluation
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.status = status
            self.totalTokens = totalTokens
        }
    }
}
