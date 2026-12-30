public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAzureDataExplorerDestinationAuthClientCertificate: Hashable, Sendable, JSON.Coded {
        public var azureClientId: String
        public let azureCredentialKind: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientCertificate.AzureCredentialKind
        public var azureTenantId: String
        public var certificatePath: String
        public var certificatePasswordKey: String?

        public init(azureClientId: String, azureTenantId: String, certificatePath: String, certificatePasswordKey: String? = nil) {
            self.azureClientId = azureClientId
            self.azureTenantId = azureTenantId
            self.certificatePath = certificatePath
            self.certificatePasswordKey = certificatePasswordKey
            self.azureCredentialKind = .clientCertificateCredential
        }

        private init(
            azureClientId: String,
            azureCredentialKind: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientCertificate.AzureCredentialKind,
            azureTenantId: String,
            certificatePath: String,
            certificatePasswordKey: String?
        ) {
            self.azureClientId = azureClientId
            self.azureCredentialKind = azureCredentialKind
            self.azureTenantId = azureTenantId
            self.certificatePath = certificatePath
            self.certificatePasswordKey = certificatePasswordKey
        }
    }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientCertificate.AzureCredentialKind {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientCertificate {
    public enum AzureCredentialKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientCertificateCredential = "client_certificate_credential"
    }
}
