public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_12
public import Datadog_Types_18

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public struct TenantBasedHandle: Sendable {
        package let contract: DatadogContracts.API
        package let handleId: String
    }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public func tenantBasedHandle(_ handleId: String) -> Datadog.Path.V2.Integration.MsTeams.Configuration.TenantBasedHandle { .init(contract: contract, handleId: handleId) }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration.TenantBasedHandle {
    public func get() async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsTenantBasedHandleResponse {
        try await self.contract.v2.integration.msTeams.configuration.tenantBasedHandles.get(handleId: self.handleId)
    }

    public func update(data: Datadog.MicrosoftTeamsUpdateTenantBasedHandleRequestData) async throws(Datadog.Failure) -> Datadog.MicrosoftTeamsTenantBasedHandleResponse {
        try await self.contract.v2.integration.msTeams.configuration.tenantBasedHandles.update(
            handleId: self.handleId,
            DatadogContracts12.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.msTeams.configuration.tenantBasedHandles.delete(handleId: self.handleId) }
}
