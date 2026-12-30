public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationAccountBasicAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.ElasticCloudIntegrationAccountBasicAuthUpdate.AuthType
        public var password: String?
        public var username: String?

        public init(password: String? = nil, username: String? = nil) {
            self.password = password
            self.username = username
            self.authType = .basic
        }

        private init(authType: Datadog.ElasticCloudIntegrationAccountBasicAuthUpdate.AuthType, password: String?, username: String?) {
            self.authType = authType
            self.password = password
            self.username = username
        }
    }
}

extension Datadog.ElasticCloudIntegrationAccountBasicAuthUpdate.AuthType {
    public var description: String { rawValue }
}

extension Datadog.ElasticCloudIntegrationAccountBasicAuthUpdate {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}
