public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_15
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Datadog.Path.V2.Budget.Instances {
    public struct Summary: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Budget.Instances {
    public var summary: Datadog.Path.V2.Budget.Instances.Summary { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Budget.Instances.Summary {
    public func get(window: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, splitDim: [String]? = nil) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetInstancesSummaryResponse {
        try await self.contract.v2.budgets.instances.summary.get(id: self.id, DatadogContracts1.V2.Budgets.Instances.Summary.Request.GetQuery(window: window, splitDim: splitDim))
    }
}
