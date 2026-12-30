import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_9

extension Datadog.Path.V2.Ci.Pipelines.Analytics {
    public struct Aggregate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci.Pipelines.Analytics {
    public var aggregate: Datadog.Path.V2.Ci.Pipelines.Analytics.Aggregate { .init(contract: contract) }
}

extension Datadog.Path.V2.Ci.Pipelines.Analytics.Aggregate {
    public func callAsFunction(
        compute: [Datadog.CIAppCompute]? = nil,
        filter: Datadog.CIAppPipelinesQueryFilter? = nil,
        groupBy: [Datadog.CIAppPipelinesGroupBy]? = nil,
        options: Datadog.CIAppQueryOptions? = nil
    ) async throws(Datadog.Failure) -> Datadog.CIAppPipelinesAnalyticsAggregateResponse {
        try await self.contract.v2.ci.pipelines.analytics.aggregate(
            DatadogContracts5.V2.Ci.Pipelines.Analytics.Aggregate.RequestValues.CallAsFunction(compute: compute, filter: filter, groupBy: groupBy, options: options)
        )
    }
}
