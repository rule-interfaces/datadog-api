public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_4
public import Datadog_Types_15
public import IETF_RFC_9562

extension Datadog.Path.V2.Budget {
    public struct CurrentPeriod: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Budget {
    public var currentPeriod: Datadog.Path.V2.Budget.CurrentPeriod { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Budget.CurrentPeriod {
    public func get() async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetPeriodResponse { try await self.contract.v2.budgets.currentPeriod.get(id: self.id) }
}
