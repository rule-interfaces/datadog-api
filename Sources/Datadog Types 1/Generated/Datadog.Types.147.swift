public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayProviderIntegrationConfig: Hashable, Sendable, JSON.Coded {
        public var bedrockRegion: String?
        public var foundryProject: String?
        public var foundryResourceId: String?
        public var location: String?
        public var projectId: String?
        public var supportedOperations: [Datadog.AiGatewayProviderIntegrationConfig.SupportedOperations]?

        public init(
            bedrockRegion: String? = nil,
            foundryProject: String? = nil,
            foundryResourceId: String? = nil,
            location: String? = nil,
            projectId: String? = nil,
            supportedOperations: [Datadog.AiGatewayProviderIntegrationConfig.SupportedOperations]? = nil
        ) {
            self.bedrockRegion = bedrockRegion
            self.foundryProject = foundryProject
            self.foundryResourceId = foundryResourceId
            self.location = location
            self.projectId = projectId
            self.supportedOperations = supportedOperations
        }
    }
}

extension Datadog.AiGatewayProviderIntegrationConfig.SupportedOperations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPENAI_CHAT_COMPLETIONS": .openaiChatCompletions
            case "OPENAI_RESPONSES": .openaiResponses
            case "ANTHROPIC_MESSAGES": .anthropicMessages
            case "SYSTEM_ONE": .systemOne
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openaiChatCompletions: "OPENAI_CHAT_COMPLETIONS"
        case .openaiResponses: "OPENAI_RESPONSES"
        case .anthropicMessages: "ANTHROPIC_MESSAGES"
        case .systemOne: "SYSTEM_ONE"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayProviderIntegrationConfig {
    public enum SupportedOperations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openaiChatCompletions
        case openaiResponses
        case anthropicMessages
        case systemOne
        case other(String)
    }
}
