public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_17
public import Datadog_Types_21

extension Datadog.Path.V2.Ndm.Tags {
    public struct Interface: Sendable {
        package let contract: DatadogContracts.API
        package let interfaceId: String
    }
}

extension Datadog.Path.V2.Ndm.Tags {
    public func interface(_ interfaceId: String) -> Datadog.Path.V2.Ndm.Tags.Interface { .init(contract: contract, interfaceId: interfaceId) }
}

extension Datadog.Path.V2.Ndm.Tags.Interface {
    public func get() async throws(Datadog.Failure) -> Datadog.ListInterfaceTagsResponse { try await self.contract.v2.ndm.tags.interfaces.get(interfaceId: self.interfaceId) }

    public func update(data: Datadog.ListInterfaceTagsResponseData? = nil) async throws(Datadog.Failure) -> Datadog.ListInterfaceTagsResponse {
        try await self.contract.v2.ndm.tags.interfaces.update(interfaceId: self.interfaceId, DatadogContracts15.V2.Ndm.Tags.Interfaces.Request.Update(data: data))
    }
}
