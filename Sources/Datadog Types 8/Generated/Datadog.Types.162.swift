public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationAccountBasicAuthResponse: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.TwilioIntegrationAccountBasicAuthResponse.AuthType
        public var username: String

        public init(username: String) {
            self.username = username
            self.authType = .basic
        }

        private init(authType: Datadog.TwilioIntegrationAccountBasicAuthResponse.AuthType, username: String) {
            self.authType = authType
            self.username = username
        }
    }
}

extension Datadog.TwilioIntegrationAccountBasicAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension Datadog.TwilioIntegrationAccountBasicAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}
