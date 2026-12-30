public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowBasicAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ServiceNowBasicAuthUpdate.TypeValue
        public var instance: Datadog.ServiceNowBasicAuthUpdateInstance?
        public var password: Datadog.ServiceNowBasicAuthUpdatePassword?
        public var username: Datadog.ServiceNowBasicAuthUpdateUsername?

        public init(
            instance: Datadog.ServiceNowBasicAuthUpdateInstance? = nil,
            password: Datadog.ServiceNowBasicAuthUpdatePassword? = nil,
            username: Datadog.ServiceNowBasicAuthUpdateUsername? = nil
        ) {
            self.instance = instance
            self.password = password
            self.username = username
            self.type = .serviceNowBasicAuth
        }

        private init(
            type: Datadog.ServiceNowBasicAuthUpdate.TypeValue,
            instance: Datadog.ServiceNowBasicAuthUpdateInstance?,
            password: Datadog.ServiceNowBasicAuthUpdatePassword?,
            username: Datadog.ServiceNowBasicAuthUpdateUsername?
        ) {
            self.type = type
            self.instance = instance
            self.password = password
            self.username = username
        }
    }
}

extension Datadog.ServiceNowBasicAuthUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceNowBasicAuthUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceNowBasicAuth = "ServiceNowBasicAuth"
    }
}
