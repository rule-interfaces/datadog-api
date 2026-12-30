public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAzureDataExplorerDestinationAuthClientSecret: Hashable, Sendable, JSON.Coded {
        public var azureClientId: String
        public var azureClientSecretKey: String
        public let azureCredentialKind: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientSecret.AzureCredentialKind
        public var azureTenantId: String

        public init(azureClientId: String, azureClientSecretKey: String, azureTenantId: String) {
            self.azureClientId = azureClientId
            self.azureClientSecretKey = azureClientSecretKey
            self.azureTenantId = azureTenantId
            self.azureCredentialKind = .clientSecretCredential
        }

        private init(
            azureClientId: String,
            azureClientSecretKey: String,
            azureCredentialKind: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientSecret.AzureCredentialKind,
            azureTenantId: String
        ) {
            self.azureClientId = azureClientId
            self.azureClientSecretKey = azureClientSecretKey
            self.azureCredentialKind = azureCredentialKind
            self.azureTenantId = azureTenantId
        }
    }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientSecret.AzureCredentialKind {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientSecret {
    public enum AzureCredentialKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientSecretCredential = "client_secret_credential"
    }
}
