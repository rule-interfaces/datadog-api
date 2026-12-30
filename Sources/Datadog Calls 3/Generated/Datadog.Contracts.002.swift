public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct IpAllowlist: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var ipAllowlist: Datadog.Path.V2.IpAllowlist { .init(contract: contract) }
}

extension Datadog.Path.V2.IpAllowlist {
    public func get() async throws(Datadog.Failure) -> Datadog.IPAllowlistResponse { try await self.contract.v2.ipAllowlist.get() }

    public func update(data: Datadog.IPAllowlistData) async throws(Datadog.Failure) -> Datadog.IPAllowlistResponse {
        try await self.contract.v2.ipAllowlist.update(DatadogContracts13.V2.IpAllowlist.Request.Update(data: data))
    }
}
