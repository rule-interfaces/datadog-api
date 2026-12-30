public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthResponse: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthResponse.AuthType

        public init() {
            self.authType = .bearerToken
        }

        private init(authType: Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthResponse.AuthType) {
            self.authType = authType
        }
    }
}

extension Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension Datadog.OpenAIUsageAndCostsIntegrationAccountBearerTokenAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerToken = "bearer_token"
    }
}
