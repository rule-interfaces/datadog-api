public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_4
public import Datadog_Types_15
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Datadog.Path.V2.Budget {
    public struct Instances: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Budget {
    public var instances: Datadog.Path.V2.Budget.Instances { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Budget.Instances {
    public func list(
        window: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        splitDim: [String]? = nil,
        sort: DatadogContracts4.V2.Budgets.Instances.Request.ListQuery.Sort? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetInstanceListResponse {
        try await self.contract.v2.budgets.instances.list(
            id: self.id,
            DatadogContracts4.V2.Budgets.Instances.Request.ListQuery(window: window, splitDim: splitDim, sort: sort, limit: limit, offset: offset)
        )
    }
}
