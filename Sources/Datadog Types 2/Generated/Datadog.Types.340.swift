public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountBearerTokenAuthResponse: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.DatabricksIntegrationAccountBearerTokenAuthResponse.AuthType

        public init() {
            self.authType = .bearerToken
        }

        private init(authType: Datadog.DatabricksIntegrationAccountBearerTokenAuthResponse.AuthType) {
            self.authType = authType
        }
    }
}

extension Datadog.DatabricksIntegrationAccountBearerTokenAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension Datadog.DatabricksIntegrationAccountBearerTokenAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerToken = "bearer_token"
    }
}
