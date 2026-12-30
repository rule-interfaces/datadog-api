public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var modelIdWire: String?
        public var supportedOperations: [Datadog.AiGatewayModelUpdateAttributes.SupportedOperations]?

        public init(modelIdWire: String? = nil, supportedOperations: [Datadog.AiGatewayModelUpdateAttributes.SupportedOperations]? = nil) {
            self.modelIdWire = modelIdWire
            self.supportedOperations = supportedOperations
        }
    }
}

extension Datadog.AiGatewayModelUpdateAttributes.SupportedOperations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANTHROPIC_MESSAGES": .anthropicMessages
            case "ANTHROPIC_COUNT_TOKENS": .anthropicCountTokens
            case "OPENAI_CHAT_COMPLETIONS": .openaiChatCompletions
            case "OPENAI_RESPONSES": .openaiResponses
            case "OPENAI_WEB_SEARCH": .openaiWebSearch
            case "OPENAI_EMBEDDINGS": .openaiEmbeddings
            case "OPENAI_DECISIONS": .openaiDecisions
            case "SYSTEM_ONE": .systemOne
            case "GEMINI_GENERATE_CONTENT": .geminiGenerateContent
            case "GEMINI_RAW_PREDICTIONS": .geminiRawPredictions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anthropicMessages: "ANTHROPIC_MESSAGES"
        case .anthropicCountTokens: "ANTHROPIC_COUNT_TOKENS"
        case .openaiChatCompletions: "OPENAI_CHAT_COMPLETIONS"
        case .openaiResponses: "OPENAI_RESPONSES"
        case .openaiWebSearch: "OPENAI_WEB_SEARCH"
        case .openaiEmbeddings: "OPENAI_EMBEDDINGS"
        case .openaiDecisions: "OPENAI_DECISIONS"
        case .systemOne: "SYSTEM_ONE"
        case .geminiGenerateContent: "GEMINI_GENERATE_CONTENT"
        case .geminiRawPredictions: "GEMINI_RAW_PREDICTIONS"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelUpdateAttributes {
    public enum SupportedOperations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anthropicMessages
        case anthropicCountTokens
        case openaiChatCompletions
        case openaiResponses
        case openaiWebSearch
        case openaiEmbeddings
        case openaiDecisions
        case systemOne
        case geminiGenerateContent
        case geminiRawPredictions
        case other(String)
    }
}
