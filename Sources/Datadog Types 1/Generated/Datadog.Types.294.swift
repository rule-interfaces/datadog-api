public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelCapabilities: Hashable, Sendable, JSON.Coded {
        public var attachment: Bool?
        public var interleavedReasoning: Bool?
        public var reasoning: Bool?
        public var structuredOutput: Bool?
        public var temperature: Bool?
        public var toolCall: Bool?

        public init(attachment: Bool? = nil, interleavedReasoning: Bool? = nil, reasoning: Bool? = nil, structuredOutput: Bool? = nil, temperature: Bool? = nil, toolCall: Bool? = nil) {
            self.attachment = attachment
            self.interleavedReasoning = interleavedReasoning
            self.reasoning = reasoning
            self.structuredOutput = structuredOutput
            self.temperature = temperature
            self.toolCall = toolCall
        }
    }
}
