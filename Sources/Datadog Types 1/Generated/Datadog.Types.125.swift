public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthUpdate.AuthType
        public var token: String?

        public init(token: String? = nil) {
            self.token = token
            self.authType = .bearerToken
        }

        private init(authType: Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthUpdate.AuthType, token: String?) {
            self.authType = authType
            self.token = token
        }
    }
}

extension Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthUpdate.AuthType {
    public var description: String { rawValue }
}

extension Datadog.AnthropicUsageAndCostsIntegrationAccountBearerTokenAuthUpdate {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerToken = "bearer_token"
    }
}
