public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_16
public import Datadog_Types_22

extension Datadog.Path.V2.Integration.Oci {
    public struct Tenancies: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Oci {
    public var tenancies: Datadog.Path.V2.Integration.Oci.Tenancies { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Oci.Tenancies {
    public func list() async throws(Datadog.Failure) -> Datadog.TenancyConfigList { try await self.contract.v2.integration.oci.tenancies.list() }

    public func create(data: Datadog.CreateTenancyConfigData) async throws(Datadog.Failure) -> Datadog.TenancyConfig {
        try await self.contract.v2.integration.oci.tenancies.create(DatadogContracts12.V2.Integration.Oci.Tenancies.Request.Create(data: data))
    }
}
