public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthRequest: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthRequest.AuthType
        public var token: String

        public init(token: String) {
            self.token = token
            self.authType = .bearerToken
        }

        private init(authType: Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthRequest.AuthType, token: String) {
            self.authType = authType
            self.token = token
        }
    }
}

extension Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerToken = "bearer_token"
    }
}
