public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_24

extension Datadog.Path.V2.Metric {
    public struct TagIndexingRules: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V2.Metric {
    public var tagIndexingRules: Datadog.Path.V2.Metric.TagIndexingRules { .init(contract: contract, metricName: metricName) }
}

extension Datadog.Path.V2.Metric.TagIndexingRules {
    public func list() async throws(Datadog.Failure) -> Datadog.TagIndexingRulesResponse { try await self.contract.v2.metrics.tagIndexingRules.list(metricName: self.metricName) }
}
