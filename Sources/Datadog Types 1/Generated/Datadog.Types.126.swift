public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureOpenAIIntegrationAccountBearerTokenAuthRequest: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.AzureOpenAIIntegrationAccountBearerTokenAuthRequest.AuthType
        public var token: String

        public init(token: String) {
            self.token = token
            self.authType = .bearerToken
        }

        private init(authType: Datadog.AzureOpenAIIntegrationAccountBearerTokenAuthRequest.AuthType, token: String) {
            self.authType = authType
            self.token = token
        }
    }
}

extension Datadog.AzureOpenAIIntegrationAccountBearerTokenAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension Datadog.AzureOpenAIIntegrationAccountBearerTokenAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerToken = "bearer_token"
    }
}
