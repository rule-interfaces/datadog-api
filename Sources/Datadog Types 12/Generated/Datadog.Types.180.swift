public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCustomEvalConfigLLMProvider: Hashable, Sendable, JSON.Coded {
        public var bedrock: Datadog.LLMObsCustomEvalConfigBedrockOptions?
        public var integrationAccountId: String?
        public var integrationProvider: Datadog.LLMObsCustomEvalConfigLLMProvider.IntegrationProvider?
        public var modelName: String?
        public var vertexAi: Datadog.LLMObsCustomEvalConfigVertexAIOptions?

        public init(
            bedrock: Datadog.LLMObsCustomEvalConfigBedrockOptions? = nil,
            integrationAccountId: String? = nil,
            integrationProvider: Datadog.LLMObsCustomEvalConfigLLMProvider.IntegrationProvider? = nil,
            modelName: String? = nil,
            vertexAi: Datadog.LLMObsCustomEvalConfigVertexAIOptions? = nil
        ) {
            self.bedrock = bedrock
            self.integrationAccountId = integrationAccountId
            self.integrationProvider = integrationProvider
            self.modelName = modelName
            self.vertexAi = vertexAi
        }
    }
}

extension Datadog.LLMObsCustomEvalConfigLLMProvider.IntegrationProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openai": .openai
            case "amazon_bedrock": .amazonBedrock
            case "anthropic": .anthropic
            case "azure_openai": .azureOpenai
            case "vertex_ai": .vertexAi
            case "llmproxy": .llmproxy
            case "deterministic": .deterministic
            case "typesafe": .typesafe
            case "datadog": .datadog
            case "datadog_ai_gateway": .datadogAiGateway
            case "insights_sponsored": .insightsSponsored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openai: "openai"
        case .amazonBedrock: "amazon_bedrock"
        case .anthropic: "anthropic"
        case .azureOpenai: "azure_openai"
        case .vertexAi: "vertex_ai"
        case .llmproxy: "llmproxy"
        case .deterministic: "deterministic"
        case .typesafe: "typesafe"
        case .datadog: "datadog"
        case .datadogAiGateway: "datadog_ai_gateway"
        case .insightsSponsored: "insights_sponsored"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsCustomEvalConfigLLMProvider {
    public enum IntegrationProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openai
        case amazonBedrock
        case anthropic
        case azureOpenai
        case vertexAi
        case llmproxy
        case deterministic
        case typesafe
        case datadog
        case datadogAiGateway
        case insightsSponsored
        case other(String)
    }
}
