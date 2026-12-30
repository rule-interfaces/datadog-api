public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_17

extension Datadog.Path.V2.Ndm {
    public struct Interfaces: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ndm {
    public var interfaces: Datadog.Path.V2.Ndm.Interfaces { .init(contract: contract) }
}

extension Datadog.Path.V2.Ndm.Interfaces {
    public func list(deviceId: String, getIpAddresses: Bool? = nil) async throws(Datadog.Failure) -> Datadog.GetInterfacesResponse {
        try await self.contract.v2.ndm.interfaces.list(DatadogContracts15.V2.Ndm.Interfaces.Request.ListQuery(deviceId: deviceId, getIpAddresses: getIpAddresses))
    }
}
