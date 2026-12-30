public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ServiceNowIntegrationUpdate.TypeValue
        public var credentials: Datadog.ServiceNowBasicAuthUpdate?

        public init(credentials: Datadog.ServiceNowBasicAuthUpdate? = nil) {
            self.credentials = credentials
            self.type = .serviceNow
        }

        private init(type: Datadog.ServiceNowIntegrationUpdate.TypeValue, credentials: Datadog.ServiceNowBasicAuthUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.ServiceNowIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceNowIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceNow = "ServiceNow"
    }
}
