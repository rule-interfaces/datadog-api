import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_23

extension Datadog.Path.V2.Cost {
    public struct Anomalies: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var anomalies: Datadog.Path.V2.Cost.Anomalies { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Anomalies {
    public func list(
        start: Int64? = nil,
        end: Int64? = nil,
        filter: String? = nil,
        minAnomalousThreshold: String? = nil,
        minCostThreshold: String? = nil,
        dismissalCause: String? = nil,
        orderBy: String? = nil,
        order: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        providerIds: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.CostAnomaliesResponse {
        try await self.contract.v2.cost.anomalies.list(
            DatadogContracts6.V2.Cost.Anomalies.Request.ListQuery(
                start: start,
                end: end,
                filter: filter,
                minAnomalousThreshold: minAnomalousThreshold,
                minCostThreshold: minCostThreshold,
                dismissalCause: dismissalCause,
                orderBy: orderBy,
                order: order,
                limit: limit,
                offset: offset,
                providerIds: providerIds
            )
        )
    }
}
