public import Datadog_Calls_1
import Datadog_Contracts_12

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public struct Tenant: Sendable {
        package let contract: DatadogContracts.API
        package let tenantId: String
    }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration {
    public func tenant(_ tenantId: String) -> Datadog.Path.V2.Integration.MsTeams.Configuration.Tenant { .init(contract: contract, tenantId: tenantId) }
}

extension Datadog.Path.V2.Integration.MsTeams.Configuration.Tenant {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.msTeams.configuration.userBinding.delete(tenantId: self.tenantId) }
}
