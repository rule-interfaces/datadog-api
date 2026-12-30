public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationAccountBearerTokenAuthResponse: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthResponse.AuthType

        public init() {
            self.authType = .bearerToken
        }

        private init(authType: Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthResponse.AuthType) {
            self.authType = authType
        }
    }
}

extension Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension Datadog.OpenAIComplianceIntegrationAccountBearerTokenAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerToken = "bearer_token"
    }
}
