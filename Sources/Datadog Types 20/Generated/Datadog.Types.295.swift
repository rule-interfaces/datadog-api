public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatadogIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DatadogIntegrationUpdate.TypeValue
        public var credentials: Datadog.DatadogAPIKeyUpdate?

        public init(credentials: Datadog.DatadogAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .datadog
        }

        private init(type: Datadog.DatadogIntegrationUpdate.TypeValue, credentials: Datadog.DatadogAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.DatadogIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DatadogIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datadog = "Datadog"
    }
}
