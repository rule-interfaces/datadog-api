public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_12
public import Datadog_Types_18

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public struct TenantBasedHandles: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public var tenantBasedHandles: Datadog.Path.V2.Integration.MsTeams.Configuration.TenantBasedHandles { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration.TenantBasedHandles {
    public func list(tenantId: String? = nil, name: String? = nil) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsTenantBasedHandlesResponse {
        try await self.contract.v2.integration.msTeams.configuration.tenantBasedHandles.list(
            DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Request.ListQuery(tenantId: tenantId, name: name)
        )
    }

    public func create(data: Datadog.MicrosoftTeamsTenantBasedHandleRequestData) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsTenantBasedHandleResponse {
        try await self.contract.v2.integration.msTeams.configuration.tenantBasedHandles.create(DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Request.Create(data: data))
    }
}
