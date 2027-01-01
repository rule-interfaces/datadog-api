public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_20
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Datadog.Path.V2.Budget.Instances {
    public struct Dimensions: Sendable {
        package let contract: DatadogContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Budget.Instances {
    public var dimensions: Datadog.Path.V2.Budget.Instances.Dimensions { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Budget.Instances.Dimensions {
    public func list(
        window: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        splitDim: [String]? = nil,
        dim: [String]? = nil,
        query: String? = nil,
        value: [String]? = nil,
        limit: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.AiGatewayBudgetInstanceDimensionListResponse {
        try await self.contract.v2.budgets.instances.dimensions.list(
            id: self.id,
            DatadogContracts1.V2.Budgets.Instances.Dimensions.Request.ListQuery(window: window, splitDim: splitDim, dim: dim, query: query, value: value, limit: limit)
        )
    }
}
