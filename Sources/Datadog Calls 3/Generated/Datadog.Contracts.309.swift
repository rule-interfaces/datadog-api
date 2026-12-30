public import Datadog_Calls_1
import Datadog_Contracts_18
public import Datadog_Types_13
public import Datadog_Types_23
public import Datadog_Types_6

extension Datadog.Path.V2.Rum.Analytics {
    public struct Aggregate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Analytics {
    public var aggregate: Datadog.Path.V2.Rum.Analytics.Aggregate { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Analytics.Aggregate {
    public func callAsFunction(
        compute: [Datadog.RUMCompute]? = nil,
        filter: Datadog.RUMQueryFilter? = nil,
        groupBy: [Datadog.RUMGroupBy]? = nil,
        options: Datadog.RUMQueryOptions? = nil,
        page: Datadog.RUMQueryPageOptions? = nil
    ) async throws(Datadog.Failure) -> Datadog.RUMAnalyticsAggregateResponse {
        try await self.contract.v2.rum.analytics.aggregate(
            DatadogContracts18.V2.Rum.Analytics.Aggregate.RequestValues.CallAsFunction(compute: compute, filter: filter, groupBy: groupBy, options: options, page: page)
        )
    }
}
