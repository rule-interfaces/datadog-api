public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_22
public import Datadog_Types_23

extension Datadog.Path.V2.Spans.Analytics {
    public struct Aggregate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Spans.Analytics {
    public var aggregate: Datadog.Path.V2.Spans.Analytics.Aggregate { .init(contract: contract) }
}

extension Datadog.Path.V2.Spans.Analytics.Aggregate {
    public func callAsFunction(data: Datadog.SpansAggregateData? = nil) async throws(Datadog.Failure) -> Datadog.SpansAggregateResponse {
        try await self.contract.v2.spans.analytics.aggregate(DatadogContracts12.V2.Spans.Analytics.Aggregate.RequestValues.CallAsFunction(data: data))
    }
}
