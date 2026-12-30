public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayProviderAttributes: Hashable, Sendable, JSON.Coded {
        public var costMultiplier: Double
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var integrationAccountId: String
        public var knownProvider: Datadog.AiGatewayProviderAttributes.KnownProvider
        public var name: String
        public var slug: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var credentialSource: Datadog.AiGatewayProviderAttributes.CredentialSource?
        public var integrationConfig: Datadog.AiGatewayProviderIntegrationConfig?
        public var status: Datadog.AiGatewayProviderStatus?
        public var zdrEligible: Bool?

        public init(
            costMultiplier: Double,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            integrationAccountId: String,
            knownProvider: Datadog.AiGatewayProviderAttributes.KnownProvider,
            name: String,
            slug: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            credentialSource: Datadog.AiGatewayProviderAttributes.CredentialSource? = nil,
            integrationConfig: Datadog.AiGatewayProviderIntegrationConfig? = nil,
            status: Datadog.AiGatewayProviderStatus? = nil,
            zdrEligible: Bool? = nil
        ) {
            self.costMultiplier = costMultiplier
            self.createdAt = createdAt
            self.integrationAccountId = integrationAccountId
            self.knownProvider = knownProvider
            self.name = name
            self.slug = slug
            self.updatedAt = updatedAt
            self.credentialSource = credentialSource
            self.integrationConfig = integrationConfig
            self.status = status
            self.zdrEligible = zdrEligible
        }
    }
}

extension Datadog.AiGatewayProviderAttributes.CredentialSource {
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

extension Datadog.AiGatewayProviderAttributes.KnownProvider {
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

extension Datadog.AiGatewayProviderAttributes {
    public enum CredentialSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case integrationAccount
        case subscription
        case other(String)
    }
}

extension Datadog.AiGatewayProviderAttributes {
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
