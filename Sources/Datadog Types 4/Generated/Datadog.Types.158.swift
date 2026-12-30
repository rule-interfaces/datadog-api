public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsInternalReasoning: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var reasoningTokens: Int64?

        public init(text: String, reasoningTokens: Int64? = nil) {
            self.text = text
            self.reasoningTokens = reasoningTokens
        }
    }
}
