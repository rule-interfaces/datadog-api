public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayProviderCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var knownProvider: Datadog.AiGatewayProviderCreateAttributes.KnownProvider
        public var name: String
        public var slug: String
        public var costMultiplier: Double?
        public var credentialSource: Datadog.AiGatewayProviderCreateAttributes.CredentialSource?
        public var initialBindings: [Datadog.AiGatewayProviderInitialBinding]?
        public var integrationAccountId: String?
        public var integrationConfig: Datadog.AiGatewayProviderIntegrationConfig?
        public var models: [Datadog.AiGatewayModelInput]?
        public var zdrEligible: Bool?

        public init(
            knownProvider: Datadog.AiGatewayProviderCreateAttributes.KnownProvider,
            name: String,
            slug: String,
            costMultiplier: Double? = nil,
            credentialSource: Datadog.AiGatewayProviderCreateAttributes.CredentialSource? = nil,
            initialBindings: [Datadog.AiGatewayProviderInitialBinding]? = nil,
            integrationAccountId: String? = nil,
            integrationConfig: Datadog.AiGatewayProviderIntegrationConfig? = nil,
            models: [Datadog.AiGatewayModelInput]? = nil,
            zdrEligible: Bool? = nil
        ) {
            self.knownProvider = knownProvider
            self.name = name
            self.slug = slug
            self.costMultiplier = costMultiplier
            self.credentialSource = credentialSource
            self.initialBindings = initialBindings
            self.integrationAccountId = integrationAccountId
            self.integrationConfig = integrationConfig
            self.models = models
            self.zdrEligible = zdrEligible
        }
    }
}

extension Datadog.AiGatewayProviderCreateAttributes.CredentialSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "integration_account": .integrationAccount
            case "subscription": .subscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .integrationAccount: "integration_account"
        case .subscription: "subscription"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayProviderCreateAttributes.KnownProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "anthropic": .anthropic
            case "openai": .openai
            case "azure_openai": .azureOpenai
            case "bedrock": .bedrock
            case "gemini": .gemini
            case "baseten": .baseten
            case "fireworks": .fireworks
            case "together": .together
            case "typesafe": .typesafe
            case "azure_foundry": .azureFoundry
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .anthropic: "anthropic"
        case .openai: "openai"
        case .azureOpenai: "azure_openai"
        case .bedrock: "bedrock"
        case .gemini: "gemini"
        case .baseten: "baseten"
        case .fireworks: "fireworks"
        case .together: "together"
        case .typesafe: "typesafe"
        case .azureFoundry: "azure_foundry"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayProviderCreateAttributes {
    public enum CredentialSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case integrationAccount
        case subscription
        case other(String)
    }
}

extension Datadog.AiGatewayProviderCreateAttributes {
    public enum KnownProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case anthropic
        case openai
        case azureOpenai
        case bedrock
        case gemini
        case baseten
        case fireworks
        case together
        case typesafe
        case azureFoundry
        case other(String)
    }
}
