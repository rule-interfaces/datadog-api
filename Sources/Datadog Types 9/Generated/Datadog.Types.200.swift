public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.AzureTenant
        public let type: Datadog.AzureIntegration.TypeValue

        public init(credentials: Datadog.AzureTenant) {
            self.credentials = credentials
            self.type = .azure
        }

        private init(credentials: Datadog.AzureTenant, type: Datadog.AzureIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.AzureIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AzureIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azure = "Azure"
    }
}
