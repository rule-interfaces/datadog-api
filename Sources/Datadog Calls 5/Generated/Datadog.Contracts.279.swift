public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_23

extension Datadog.Path.V2.Metric {
    public struct Assets: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V2.Metric {
    public var assets: Datadog.Path.V2.Metric.Assets { .init(contract: contract, metricName: metricName) }
}

extension Datadog.Path.V2.Metric.Assets {
    public func list() async throws(Datadog.Failure) -> Datadog.MetricAssetsResponse { try await self.contract.v2.metrics.assets.list(metricName: self.metricName) }
}
