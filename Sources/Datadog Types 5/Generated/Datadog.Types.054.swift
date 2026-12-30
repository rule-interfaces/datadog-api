public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationAccountBearerTokenAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthUpdate.AuthType
        public var token: String?

        public init(token: String? = nil) {
            self.token = token
            self.authType = .bearerToken
        }

        private init(authType: Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthUpdate.AuthType, token: String?) {
            self.authType = authType
            self.token = token
        }
    }
}

extension Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthUpdate.AuthType {
    public var description: String { rawValue }
}

extension Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthUpdate {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerToken = "bearer_token"
    }
}
