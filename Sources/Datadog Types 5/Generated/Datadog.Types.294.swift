public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAzureDataExplorerDestinationAuthWorkloadIdentity: Hashable, Sendable, JSON.Coded {
        public let azureCredentialKind: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthWorkloadIdentity.AzureCredentialKind
        public var clientId: String?
        public var tenantId: String?
        public var tokenFilePath: String?

        public init(clientId: String? = nil, tenantId: String? = nil, tokenFilePath: String? = nil) {
            self.clientId = clientId
            self.tenantId = tenantId
            self.tokenFilePath = tokenFilePath
            self.azureCredentialKind = .workloadIdentity
        }

        private init(
            azureCredentialKind: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthWorkloadIdentity.AzureCredentialKind,
            clientId: String?,
            tenantId: String?,
            tokenFilePath: String?
        ) {
            self.azureCredentialKind = azureCredentialKind
            self.clientId = clientId
            self.tenantId = tenantId
            self.tokenFilePath = tokenFilePath
        }
    }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthWorkloadIdentity.AzureCredentialKind {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthWorkloadIdentity {
    public enum AzureCredentialKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workloadIdentity = "workload_identity"
    }
}
