public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelInferenceIntegrationAccountBearerTokenAuthResponse: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.OpenAIModelInferenceIntegrationAccountBearerTokenAuthResponse.AuthType

        public init() {
            self.authType = .bearerToken
        }

        private init(authType: Datadog.OpenAIModelInferenceIntegrationAccountBearerTokenAuthResponse.AuthType) {
            self.authType = authType
        }
    }
}

extension Datadog.OpenAIModelInferenceIntegrationAccountBearerTokenAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension Datadog.OpenAIModelInferenceIntegrationAccountBearerTokenAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerToken = "bearer_token"
    }
}
