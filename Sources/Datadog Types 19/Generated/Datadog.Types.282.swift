public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowBasicAuth: Hashable, Sendable, JSON.Coded {
        public var instance: Datadog.ServiceNowBasicAuthInstance
        public var password: Datadog.ServiceNowBasicAuthPassword
        public let type: Datadog.ServiceNowBasicAuth.TypeValue
        public var username: Datadog.ServiceNowBasicAuthUsername

        public init(instance: Datadog.ServiceNowBasicAuthInstance, password: Datadog.ServiceNowBasicAuthPassword, username: Datadog.ServiceNowBasicAuthUsername) {
            self.instance = instance
            self.password = password
            self.username = username
            self.type = .serviceNowBasicAuth
        }

        private init(
            instance: Datadog.ServiceNowBasicAuthInstance,
            password: Datadog.ServiceNowBasicAuthPassword,
            type: Datadog.ServiceNowBasicAuth.TypeValue,
            username: Datadog.ServiceNowBasicAuthUsername
        ) {
            self.instance = instance
            self.password = password
            self.type = type
            self.username = username
        }
    }
}

extension Datadog.ServiceNowBasicAuth.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceNowBasicAuth {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceNowBasicAuth = "ServiceNowBasicAuth"
    }
}
