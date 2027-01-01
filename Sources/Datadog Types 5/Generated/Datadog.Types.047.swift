public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICodexIntegrationAccountBearerTokenAuthRequest: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.OpenAICodexIntegrationAccountBearerTokenAuthRequest.AuthType
        public var token: String

        public init(token: String) {
            self.token = token
            self.authType = .bearerToken
        }

        private init(authType: Datadog.OpenAICodexIntegrationAccountBearerTokenAuthRequest.AuthType, token: String) {
            self.authType = authType
            self.token = token
        }
    }
}

extension Datadog.OpenAICodexIntegrationAccountBearerTokenAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension Datadog.OpenAICodexIntegrationAccountBearerTokenAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerToken = "bearer_token"
    }
}
