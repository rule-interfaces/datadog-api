public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_12
public import Datadog_Types_23
public import Datadog_Types_4

extension Datadog.Path.V2.Logs.Analytics {
    public struct Aggregate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs.Analytics {
    public var aggregate: Datadog.Path.V2.Logs.Analytics.Aggregate { .init(contract: contract) }
}

extension Datadog.Path.V2.Logs.Analytics.Aggregate {
    public func callAsFunction(
        compute: [Datadog.LogsCompute]? = nil,
        filter: Datadog.LogsQueryFilter? = nil,
        groupBy: [Datadog.LogsGroupBy]? = nil,
        options: Datadog.LogsQueryOptions? = nil,
        page: Datadog.LogsAggregateRequestPage? = nil
    ) async throws(Datadog.Failure) -> Datadog.LogsAggregateResponse {
        try await self.contract.v2.logs.analytics.aggregate(
            DatadogContracts14.V2.Logs.Analytics.Aggregate.RequestValues.CallAsFunction(compute: compute, filter: filter, groupBy: groupBy, options: options, page: page)
        )
    }
}
