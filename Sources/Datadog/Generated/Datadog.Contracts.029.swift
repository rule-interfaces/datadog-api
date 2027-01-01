public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_15
public import Datadog_Types_9
public import IETF_RFC_9562

extension Datadog.Path.V2.Budget.Instances {
    public struct Capacity: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Budget.Instances {
    public var capacity: Datadog.Path.V2.Budget.Instances.Capacity { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Budget.Instances.Capacity {
    public func create(data: Datadog.AiGatewayBudgetInstanceCapacityOverrideData) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetInstanceResponse {
        try await self.contract.v2.budgets.instances.capacity.create(id: self.id, DatadogContracts1.V2.Budgets.Instances.Capacity.Request.Create(data: data))
    }
}
