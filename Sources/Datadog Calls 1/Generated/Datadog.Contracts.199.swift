import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_10

extension Datadog.Path.V2.Cost.TagMetadata {
    public struct Metrics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.TagMetadata {
    public var metrics: Datadog.Path.V2.Cost.TagMetadata.Metrics { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.TagMetadata.Metrics {
    public func list(filterMonth: String, filterProvider: String? = nil) async throws(Datadog.Failure) -> Datadog.CostMetricsResponse {
        try await self.contract.v2.cost.tagMetadata.metrics.list(DatadogContracts6.V2.Cost.TagMetadata.Metrics.Request.ListQuery(filterMonth: filterMonth, filterProvider: filterProvider))
    }
}
