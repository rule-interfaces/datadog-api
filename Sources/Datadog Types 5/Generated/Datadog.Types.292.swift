public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity: Hashable, Sendable, JSON.Coded {
        public let azureCredentialKind: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity.AzureCredentialKind
        public var userAssignedManagedIdentityId: String?
        public var userAssignedManagedIdentityIdType: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity.UserAssignedManagedIdentityIdType?

        public init(
            userAssignedManagedIdentityId: String? = nil,
            userAssignedManagedIdentityIdType: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity.UserAssignedManagedIdentityIdType? = nil
        ) {
            self.userAssignedManagedIdentityId = userAssignedManagedIdentityId
            self.userAssignedManagedIdentityIdType = userAssignedManagedIdentityIdType
            self.azureCredentialKind = .managedIdentity
        }

        private init(
            azureCredentialKind: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity.AzureCredentialKind,
            userAssignedManagedIdentityId: String?,
            userAssignedManagedIdentityIdType: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity.UserAssignedManagedIdentityIdType?
        ) {
            self.azureCredentialKind = azureCredentialKind
            self.userAssignedManagedIdentityId = userAssignedManagedIdentityId
            self.userAssignedManagedIdentityIdType = userAssignedManagedIdentityIdType
        }
    }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity.AzureCredentialKind {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity.UserAssignedManagedIdentityIdType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client_id": .clientId
            case "object_id": .objectId
            case "resource_id": .resourceId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientId: "client_id"
        case .objectId: "object_id"
        case .resourceId: "resource_id"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity {
    public enum AzureCredentialKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedIdentity = "managed_identity"
    }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuthManagedIdentity {
    public enum UserAssignedManagedIdentityIdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientId
        case objectId
        case resourceId
        case other(String)
    }
}
