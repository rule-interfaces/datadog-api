public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Integration.Oci {
    public struct Tenancy: Sendable {
        package let contract: DatadogContracts.API
        package let tenancyOcid: String
    }
}

extension Datadog.Path.V2.Integration.Oci {
    public func tenancy(_ tenancyOcid: String) -> Datadog.Path.V2.Integration.Oci.Tenancy { .init(contract: contract, tenancyOcid: tenancyOcid) }
}

extension Datadog.Path.V2.Integration.Oci.Tenancy {
    public func get() async throws(Datadog.Failure) -> Datadog.TenancyConfig { try await self.contract.v2.integration.oci.tenancies.get(tenancyOcid: self.tenancyOcid) }

    public func update(data: Datadog.UpdateTenancyConfigData) async throws(Datadog.Failure) -> Datadog.TenancyConfig {
        try await self.contract.v2.integration.oci.tenancies.update(tenancyOcid: self.tenancyOcid, DatadogContracts12.V2.Integration.Oci.Tenancies.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.oci.tenancies.delete(tenancyOcid: self.tenancyOcid) }
}
