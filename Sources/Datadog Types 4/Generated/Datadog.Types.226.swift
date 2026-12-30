public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigInferenceParams: Hashable, Sendable, JSON.Coded {
        public var frequencyPenalty: Double?
        public var maxTokens: Int64?
        public var presencePenalty: Double?
        public var temperature: Double?
        public var topK: Int64?
        public var topP: Double?

        public init(frequencyPenalty: Double? = nil, maxTokens: Int64? = nil, presencePenalty: Double? = nil, temperature: Double? = nil, topK: Int64? = nil, topP: Double? = nil) {
            self.frequencyPenalty = frequencyPenalty
            self.maxTokens = maxTokens
            self.presencePenalty = presencePenalty
            self.temperature = temperature
            self.topK = topK
            self.topP = topP
        }
    }
}
