public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelLimits: Hashable, Sendable, JSON.Coded {
        public var contextWindowTokens: Int64?
        public var maxInputTokens: Int64?
        public var maxOutputTokens: Int64?

        public init(contextWindowTokens: Int64? = nil, maxInputTokens: Int64? = nil, maxOutputTokens: Int64? = nil) {
            self.contextWindowTokens = contextWindowTokens
            self.maxInputTokens = maxInputTokens
            self.maxOutputTokens = maxOutputTokens
        }
    }
}
