public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_11
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON

extension Datadog.Path.V1.Integration {
    public struct Gcp: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration {
    public var gcp: Datadog.Path.V1.Integration.Gcp { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Gcp {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Datadog.Failure) -> [Datadog.GCPAccount] { try await self.contract.v1.integration.gcp.list() }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        authProviderX509CertUrl: String? = nil,
        authUri: String? = nil,
        automute: Bool? = nil,
        clientEmail: String? = nil,
        clientId: String? = nil,
        clientX509CertUrl: String? = nil,
        cloudRunRevisionFilters: [String]? = nil,
        errors: [String]? = nil,
        hostFilters: String? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        isCspmEnabled: Bool? = nil,
        isResourceChangeCollectionEnabled: Bool? = nil,
        isSecurityCommandCenterEnabled: Bool? = nil,
        monitoredResourceConfigs: [Datadog.GCPMonitoredResourceConfig]? = nil,
        privateKey: String? = nil,
        privateKeyId: String? = nil,
        projectId: String? = nil,
        resourceCollectionEnabled: Bool? = nil,
        tokenUri: String? = nil,
        type: String? = nil
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.integration.gcp.create(
            DatadogContracts14.V1.Integration.Gcp.Request.Create(
                authProviderX509CertUrl: authProviderX509CertUrl,
                authUri: authUri,
                automute: automute,
                clientEmail: clientEmail,
                clientId: clientId,
                clientX509CertUrl: clientX509CertUrl,
                cloudRunRevisionFilters: cloudRunRevisionFilters,
                errors: errors,
                hostFilters: hostFilters,
                id: id,
                isCspmEnabled: isCspmEnabled,
                isResourceChangeCollectionEnabled: isResourceChangeCollectionEnabled,
                isSecurityCommandCenterEnabled: isSecurityCommandCenterEnabled,
                monitoredResourceConfigs: monitoredResourceConfigs,
                privateKey: privateKey,
                privateKeyId: privateKeyId,
                projectId: projectId,
                resourceCollectionEnabled: resourceCollectionEnabled,
                tokenUri: tokenUri,
                type: type
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        authProviderX509CertUrl: String? = nil,
        authUri: String? = nil,
        automute: Bool? = nil,
        clientEmail: String? = nil,
        clientId: String? = nil,
        clientX509CertUrl: String? = nil,
        cloudRunRevisionFilters: [String]? = nil,
        errors: [String]? = nil,
        hostFilters: String? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        isCspmEnabled: Bool? = nil,
        isResourceChangeCollectionEnabled: Bool? = nil,
        isSecurityCommandCenterEnabled: Bool? = nil,
        monitoredResourceConfigs: [Datadog.GCPMonitoredResourceConfig]? = nil,
        privateKey: String? = nil,
        privateKeyId: String? = nil,
        projectId: String? = nil,
        resourceCollectionEnabled: Bool? = nil,
        tokenUri: String? = nil,
        type: String? = nil
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.integration.gcp.update(
            DatadogContracts14.V1.Integration.Gcp.Request.Update(
                authProviderX509CertUrl: authProviderX509CertUrl,
                authUri: authUri,
                automute: automute,
                clientEmail: clientEmail,
                clientId: clientId,
                clientX509CertUrl: clientX509CertUrl,
                cloudRunRevisionFilters: cloudRunRevisionFilters,
                errors: errors,
                hostFilters: hostFilters,
                id: id,
                isCspmEnabled: isCspmEnabled,
                isResourceChangeCollectionEnabled: isResourceChangeCollectionEnabled,
                isSecurityCommandCenterEnabled: isSecurityCommandCenterEnabled,
                monitoredResourceConfigs: monitoredResourceConfigs,
                privateKey: privateKey,
                privateKeyId: privateKeyId,
                projectId: projectId,
                resourceCollectionEnabled: resourceCollectionEnabled,
                tokenUri: tokenUri,
                type: type
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(
        authProviderX509CertUrl: String? = nil,
        authUri: String? = nil,
        automute: Bool? = nil,
        clientEmail: String? = nil,
        clientId: String? = nil,
        clientX509CertUrl: String? = nil,
        cloudRunRevisionFilters: [String]? = nil,
        errors: [String]? = nil,
        hostFilters: String? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        isCspmEnabled: Bool? = nil,
        isResourceChangeCollectionEnabled: Bool? = nil,
        isSecurityCommandCenterEnabled: Bool? = nil,
        monitoredResourceConfigs: [Datadog.GCPMonitoredResourceConfig]? = nil,
        privateKey: String? = nil,
        privateKeyId: String? = nil,
        projectId: String? = nil,
        resourceCollectionEnabled: Bool? = nil,
        tokenUri: String? = nil,
        type: String? = nil
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.integration.gcp.delete(
            DatadogContracts14.V1.Integration.Gcp.Request.Delete(
                authProviderX509CertUrl: authProviderX509CertUrl,
                authUri: authUri,
                automute: automute,
                clientEmail: clientEmail,
                clientId: clientId,
                clientX509CertUrl: clientX509CertUrl,
                cloudRunRevisionFilters: cloudRunRevisionFilters,
                errors: errors,
                hostFilters: hostFilters,
                id: id,
                isCspmEnabled: isCspmEnabled,
                isResourceChangeCollectionEnabled: isResourceChangeCollectionEnabled,
                isSecurityCommandCenterEnabled: isSecurityCommandCenterEnabled,
                monitoredResourceConfigs: monitoredResourceConfigs,
                privateKey: privateKey,
                privateKeyId: privateKeyId,
                projectId: projectId,
                resourceCollectionEnabled: resourceCollectionEnabled,
                tokenUri: tokenUri,
                type: type
            )
        )
    }
}
