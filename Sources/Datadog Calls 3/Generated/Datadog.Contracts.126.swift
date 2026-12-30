public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_16

extension Datadog.Path.V2 {
    public struct ModelGroups: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var modelGroups: Datadog.Path.V2.ModelGroups { .init(contract: contract) }
}

extension Datadog.Path.V2.ModelGroups {
    public func list() async throws(Datadog.Failure) -> Datadog.AiGatewayModelGroupListResponse { try await self.contract.v2.modelGroups.list() }

    public func create(data: Datadog.AiGatewayModelGroupCreateData) async throws(Datadog.Failure) -> Datadog.AiGatewayModelGroupResponse {
        try await self.contract.v2.modelGroups.create(DatadogContracts15.V2.ModelGroups.Request.Create(data: data))
    }
}
