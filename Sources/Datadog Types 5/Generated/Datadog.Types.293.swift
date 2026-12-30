public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion: Hashable, Sendable, JSON.Coded {
        public let azureCredentialKind: Datadog.ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion.AzureCredentialKind
        public var clientAssertionClientId: String
        public var clientAssertionTenantId: String
        public var userAssignedManagedIdentityId: String?
        public var userAssignedManagedIdentityIdType: Datadog.ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion.UserAssignedManagedIdentityIdType?

        public init(
            clientAssertionClientId: String,
            clientAssertionTenantId: String,
            userAssignedManagedIdentityId: String? = nil,
            userAssignedManagedIdentityIdType: Datadog.ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion.UserAssignedManagedIdentityIdType? = nil
        ) {
            self.clientAssertionClientId = clientAssertionClientId
            self.clientAssertionTenantId = clientAssertionTenantId
            self.userAssignedManagedIdentityId = userAssignedManagedIdentityId
            self.userAssignedManagedIdentityIdType = userAssignedManagedIdentityIdType
            self.azureCredentialKind = .managedIdentityClientAssertion
        }

        private init(
            azureCredentialKind: Datadog.ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion.AzureCredentialKind,
            clientAssertionClientId: String,
            clientAssertionTenantId: String,
            userAssignedManagedIdentityId: String?,
            userAssignedManagedIdentityIdType: Datadog.ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion.UserAssignedManagedIdentityIdType?
        ) {
            self.azureCredentialKind = azureCredentialKind
            self.clientAssertionClientId = clientAssertionClientId
            self.clientAssertionTenantId = clientAssertionTenantId
            self.userAssignedManagedIdentityId = userAssignedManagedIdentityId
            self.userAssignedManagedIdentityIdType = userAssignedManagedIdentityIdType
        }
    }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion.AzureCredentialKind {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion.UserAssignedManagedIdentityIdType {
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

extension Datadog.ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion {
    public enum AzureCredentialKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedIdentityClientAssertion = "managed_identity_client_assertion"
    }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerManagedIdentityClientAssertion {
    public enum UserAssignedManagedIdentityIdType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientId
        case objectId
        case resourceId
        case other(String)
    }
}
