public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_15
public import Datadog_Types_9
public import IETF_RFC_9562

extension Datadog.Path.V2.Budget.Instances {
    public struct Reset: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Budget.Instances {
    public var reset: Datadog.Path.V2.Budget.Instances.Reset { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Budget.Instances.Reset {
    public func callAsFunction(data: Datadog.AiGatewayBudgetInstanceResetData) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetInstanceResponse {
        try await self.contract.v2.budgets.instances.reset(id: self.id, DatadogContracts1.V2.Budgets.Instances.Reset.RequestValues.CallAsFunction(data: data))
    }
}
