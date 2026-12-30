public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_9

extension Datadog.Path.V2 {
    public struct ModelGroup: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2 {
    public func modelGroup(_ id: String) -> Datadog.Path.V2.ModelGroup { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.ModelGroup {
    public func get() async throws(Datadog.Failure) -> Datadog.AiGatewayModelGroupResponse { try await self.contract.v2.modelGroups.get(id: self.id) }

    public func update(data: Datadog.AiGatewayModelGroupUpdateData) async throws(Datadog.Failure) -> Datadog.AiGatewayModelGroupResponse {
        try await self.contract.v2.modelGroups.update(id: self.id, DatadogContracts15.V2.ModelGroups.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.modelGroups.delete(id: self.id) }
}
