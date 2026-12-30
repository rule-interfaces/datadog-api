public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AzureIntegrationUpdate.TypeValue
        public var credentials: Datadog.AzureTenantUpdate?

        public init(credentials: Datadog.AzureTenantUpdate? = nil) {
            self.credentials = credentials
            self.type = .azure
        }

        private init(type: Datadog.AzureIntegrationUpdate.TypeValue, credentials: Datadog.AzureTenantUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.AzureIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AzureIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azure = "Azure"
    }
}
