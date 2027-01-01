import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_9

extension Datadog.Path.V2.Ci.Tests.Analytics {
    public struct Aggregate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci.Tests.Analytics {
    public var aggregate: Datadog.Path.V2.Ci.Tests.Analytics.Aggregate { .init(contract: contract) }
}

extension Datadog.Path.V2.Ci.Tests.Analytics.Aggregate {
    public func callAsFunction(
        compute: [Datadog.CIAppCompute]? = nil,
        filter: Datadog.CIAppTestsQueryFilter? = nil,
        groupBy: [Datadog.CIAppTestsGroupBy]? = nil,
        options: Datadog.CIAppQueryOptions? = nil
    ) async throws(Datadog.Failure) -> Datadog.CIAppTestsAnalyticsAggregateResponse {
        try await self.contract.v2.ci.tests.analytics.aggregate(
            DatadogContracts2.V2.Ci.Tests.Analytics.Aggregate.RequestValues.CallAsFunction(compute: compute, filter: filter, groupBy: groupBy, options: options)
        )
    }
}
