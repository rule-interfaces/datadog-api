public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatadogIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.DatadogAPIKey
        public let type: Datadog.DatadogIntegration.TypeValue

        public init(credentials: Datadog.DatadogAPIKey) {
            self.credentials = credentials
            self.type = .datadog
        }

        private init(credentials: Datadog.DatadogAPIKey, type: Datadog.DatadogIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.DatadogIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DatadogIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datadog = "Datadog"
    }
}
