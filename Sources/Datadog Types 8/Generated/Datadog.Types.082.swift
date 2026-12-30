public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationAccountBasicAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.TwilioIntegrationAccountBasicAuthUpdate.AuthType
        public var password: String?
        public var username: String?

        public init(password: String? = nil, username: String? = nil) {
            self.password = password
            self.username = username
            self.authType = .basic
        }

        private init(authType: Datadog.TwilioIntegrationAccountBasicAuthUpdate.AuthType, password: String?, username: String?) {
            self.authType = authType
            self.password = password
            self.username = username
        }
    }
}

extension Datadog.TwilioIntegrationAccountBasicAuthUpdate.AuthType {
    public var description: String { rawValue }
}

extension Datadog.TwilioIntegrationAccountBasicAuthUpdate {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}
