public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationAccountBasicAuthResponse: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.ElasticCloudIntegrationAccountBasicAuthResponse.AuthType
        public var username: String

        public init(username: String) {
            self.username = username
            self.authType = .basic
        }

        private init(authType: Datadog.ElasticCloudIntegrationAccountBasicAuthResponse.AuthType, username: String) {
            self.authType = authType
            self.username = username
        }
    }
}

extension Datadog.ElasticCloudIntegrationAccountBasicAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension Datadog.ElasticCloudIntegrationAccountBasicAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}
