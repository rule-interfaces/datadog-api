public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthUpdate.AuthType
        public var token: String?

        public init(token: String? = nil) {
            self.token = token
            self.authType = .bearerToken
        }

        private init(authType: Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthUpdate.AuthType, token: String?) {
            self.authType = authType
            self.token = token
        }
    }
}

extension Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthUpdate.AuthType {
    public var description: String { rawValue }
}

extension Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthUpdate {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerToken = "bearer_token"
    }
}
