public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_4
public import Datadog_Types_15
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct Budget: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func budget(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Budget { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Budget {
    public func get() async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetResponse { try await self.contract.v2.budgets.get(id: self.id) }

    public func update(data: Datadog.AiGatewayBudgetUpdateData) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetResponse {
        try await self.contract.v2.budgets.update(id: self.id, DatadogContracts4.V2.Budgets.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.budgets.delete(id: self.id) }
}
