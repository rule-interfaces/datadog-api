public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAzureDataExplorerDestinationAuthAzureCli: Hashable, Sendable, JSON.Coded {
        public let azureCredentialKind: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthAzureCli.AzureCredentialKind

        public init() {
            self.azureCredentialKind = .azureCli
        }

        private init(azureCredentialKind: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthAzureCli.AzureCredentialKind) {
            self.azureCredentialKind = azureCredentialKind
        }
    }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthAzureCli.AzureCredentialKind {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthAzureCli {
    public enum AzureCredentialKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureCli = "azure_cli"
    }
}
