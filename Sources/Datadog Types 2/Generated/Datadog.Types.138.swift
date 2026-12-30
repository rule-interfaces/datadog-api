public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationAccountBasicAuthRequest: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.ElasticCloudIntegrationAccountBasicAuthRequest.AuthType
        public var password: String
        public var username: String

        public init(password: String, username: String) {
            self.password = password
            self.username = username
            self.authType = .basic
        }

        private init(authType: Datadog.ElasticCloudIntegrationAccountBasicAuthRequest.AuthType, password: String, username: String) {
            self.authType = authType
            self.password = password
            self.username = username
        }
    }
}

extension Datadog.ElasticCloudIntegrationAccountBasicAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension Datadog.ElasticCloudIntegrationAccountBasicAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}
