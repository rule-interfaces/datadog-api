public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.ServiceNowBasicAuth
        public let type: Datadog.ServiceNowIntegration.TypeValue

        public init(credentials: Datadog.ServiceNowBasicAuth) {
            self.credentials = credentials
            self.type = .serviceNow
        }

        private init(credentials: Datadog.ServiceNowBasicAuth, type: Datadog.ServiceNowIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.ServiceNowIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceNowIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceNow = "ServiceNow"
    }
}
