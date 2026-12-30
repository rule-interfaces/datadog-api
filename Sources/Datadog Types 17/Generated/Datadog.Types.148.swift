public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsInferenceRunResult: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var finishReason: String
        public var inferenceCodes: [Datadog.LLMObsInferenceCode]
        public var inputTokens: Int64
        public var latency: Int64
        public var outputTokens: Int64
        public var tools: [Datadog.LLMObsInferenceTool]
        public var totalTokens: Int64
        public var assessment: String?
        public var internalReasoning: Datadog.LLMObsInternalReasoning?

        public init(
            content: String,
            finishReason: String,
            inferenceCodes: [Datadog.LLMObsInferenceCode],
            inputTokens: Int64,
            latency: Int64,
            outputTokens: Int64,
            tools: [Datadog.LLMObsInferenceTool],
            totalTokens: Int64,
            assessment: String? = nil,
            internalReasoning: Datadog.LLMObsInternalReasoning? = nil
        ) {
            self.content = content
            self.finishReason = finishReason
            self.inferenceCodes = inferenceCodes
            self.inputTokens = inputTokens
            self.latency = latency
            self.outputTokens = outputTokens
            self.tools = tools
            self.totalTokens = totalTokens
            self.assessment = assessment
            self.internalReasoning = internalReasoning
        }
    }
}
