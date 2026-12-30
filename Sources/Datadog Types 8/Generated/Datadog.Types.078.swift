public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporalCloudOpenMetricsIntegrationAccountBearerTokenAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.TemporalCloudOpenMetricsIntegrationAccountBearerTokenAuthUpdate.AuthType
        public var token: String?

        public init(token: String? = nil) {
            self.token = token
            self.authType = .bearerToken
        }

        private init(authType: Datadog.TemporalCloudOpenMetricsIntegrationAccountBearerTokenAuthUpdate.AuthType, token: String?) {
            self.authType = authType
            self.token = token
        }
    }
}

extension Datadog.TemporalCloudOpenMetricsIntegrationAccountBearerTokenAuthUpdate.AuthType {
    public var description: String { rawValue }
}

extension Datadog.TemporalCloudOpenMetricsIntegrationAccountBearerTokenAuthUpdate {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerToken = "bearer_token"
    }
}
