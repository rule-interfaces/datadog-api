public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaudeComplianceIntegrationAccountBearerTokenAuthResponse: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.ClaudeComplianceIntegrationAccountBearerTokenAuthResponse.AuthType

        public init() {
            self.authType = .bearerToken
        }

        private init(authType: Datadog.ClaudeComplianceIntegrationAccountBearerTokenAuthResponse.AuthType) {
            self.authType = authType
        }
    }
}

extension Datadog.ClaudeComplianceIntegrationAccountBearerTokenAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension Datadog.ClaudeComplianceIntegrationAccountBearerTokenAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerToken = "bearer_token"
    }
}
