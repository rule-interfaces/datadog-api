public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_20
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelCatalogEntryAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var modelIdCanonical: String
        public var modelIdWire: String
        public var providerId: Int64
        public var source: Datadog.AiGatewayModelCatalogEntryAttributes.Source
        public var supportedOperations: [Datadog.AiGatewayModelCatalogEntryAttributes.SupportedOperations]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: Datadog.AiGatewayModelMetadata?
        public var pricing: Datadog.AiGatewayModelPricingAttributes?
        public var zdr: Datadog.AiGatewayModelZdr?

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            modelIdCanonical: String,
            modelIdWire: String,
            providerId: Int64,
            source: Datadog.AiGatewayModelCatalogEntryAttributes.Source,
            supportedOperations: [Datadog.AiGatewayModelCatalogEntryAttributes.SupportedOperations],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metadata: Datadog.AiGatewayModelMetadata? = nil,
            pricing: Datadog.AiGatewayModelPricingAttributes? = nil,
            zdr: Datadog.AiGatewayModelZdr? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.modelIdCanonical = modelIdCanonical
            self.modelIdWire = modelIdWire
            self.providerId = providerId
            self.source = source
            self.supportedOperations = supportedOperations
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.pricing = pricing
            self.zdr = zdr
        }
    }
}

extension Datadog.AiGatewayModelCatalogEntryAttributes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "discovered": .discovered
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discovered: "discovered"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelCatalogEntryAttributes.SupportedOperations {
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

extension Datadog.AiGatewayModelCatalogEntryAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discovered
        case manual
        case other(String)
    }
}

extension Datadog.AiGatewayModelCatalogEntryAttributes {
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
