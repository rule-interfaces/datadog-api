public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_5

extension Datadog.Path.V1 {
    public struct Metrics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var metrics: Datadog.Path.V1.Metrics { .init(contract: contract) }
}

extension Datadog.Path.V1.Metrics {
    public func list(from: Int64, host: String? = nil, tagFilter: String? = nil) async throws(Datadog.Failure) -> Datadog.MetricsListResponse {
        try await self.contract.v1.metrics.list(DatadogContracts14.V1.Metrics.Request.ListQuery(from: from, host: host, tagFilter: tagFilter))
    }
}
