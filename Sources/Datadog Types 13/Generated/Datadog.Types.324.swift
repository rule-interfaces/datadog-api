public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineDatabaseSourceEngineAuthCredential: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineAzureDataExplorerDestinationAuthAzureCli(Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthAzureCli)
        indirect case observabilityPipelineAzureDataExplorerDestinationAuthClientSecret(Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientSecret)
        indirect case observabilityPipelineAzureDataExplorerDestinationAuthClientCertificate(Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientCertificate)
        indirect case observabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity(Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity)
        indirect case observabilityPipelineAzureDataExplorerManagedIdentityClientAssertion(Datadog.ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion)
        indirect case observabilityPipelineAzureDataExplorerDestinationAuthWorkloadIdentity(Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthWorkloadIdentity)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineDatabaseSourceEngineAuthCredential {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["azure_credential_kind"] == .string("client_secret_credential") {
                    return .observabilityPipelineAzureDataExplorerDestinationAuthClientSecret(try Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientSecret.coder.parse(json: json))
                }
                if json.isObject && json["azure_credential_kind"] == .string("client_certificate_credential") {
                    return .observabilityPipelineAzureDataExplorerDestinationAuthClientCertificate(
                        try Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientCertificate.coder.parse(json: json)
                    )
                }
                if json.isObject && json["azure_credential_kind"] == .string("managed_identity_client_assertion") {
                    return .observabilityPipelineAzureDataExplorerManagedIdentityClientAssertion(
                        try Datadog.ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion.coder.parse(json: json)
                    )
                }
                if json.isObject && json["azure_credential_kind"] == .string("azure_cli") {
                    return .observabilityPipelineAzureDataExplorerDestinationAuthAzureCli(try Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthAzureCli.coder.parse(json: json))
                }
                if json.isObject && json["azure_credential_kind"] == .string("managed_identity") {
                    return .observabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity(
                        try Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity.coder.parse(json: json)
                    )
                }
                if json.isObject && json["azure_credential_kind"] == .string("workload_identity") {
                    return .observabilityPipelineAzureDataExplorerDestinationAuthWorkloadIdentity(
                        try Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthWorkloadIdentity.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineAzureDataExplorerDestinationAuthAzureCli(let value): try Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthAzureCli.coder.json(value)
                case .observabilityPipelineAzureDataExplorerDestinationAuthClientSecret(let value): try Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientSecret.coder.json(value)

                case .observabilityPipelineAzureDataExplorerDestinationAuthClientCertificate(let value):
                    try Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthClientCertificate.coder.json(value)

                case .observabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity(let value):
                    try Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity.coder.json(value)

                case .observabilityPipelineAzureDataExplorerManagedIdentityClientAssertion(let value):
                    try Datadog.ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion.coder.json(value)

                case .observabilityPipelineAzureDataExplorerDestinationAuthWorkloadIdentity(let value):
                    try Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthWorkloadIdentity.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}
