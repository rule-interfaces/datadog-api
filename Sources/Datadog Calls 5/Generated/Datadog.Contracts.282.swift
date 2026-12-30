public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_15
public import Datadog_Types_19

extension Datadog.Path.V2.Metric {
    public struct TagIndexingRuleExemptions: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V2.Metric {
    public var tagIndexingRuleExemptions: Datadog.Path.V2.Metric.TagIndexingRuleExemptions { .init(contract: contract, metricName: metricName) }
}

extension Datadog.Path.V2.Metric.TagIndexingRuleExemptions {
    public func get() async throws(Datadog.Failure) -> Datadog.TagIndexingRuleExemptionResponse { try await self.contract.v2.metrics.tagIndexingRuleExemptions.get(metricName: self.metricName) }

    public func create(data: Datadog.TagIndexingRuleExemptionCreateData) async throws(Datadog.Failure) -> Datadog.TagIndexingRuleExemptionResponse {
        try await self.contract.v2.metrics.tagIndexingRuleExemptions.create(metricName: self.metricName, DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Request.Create(data: data))
    }

    public func replace(data: Datadog.TagIndexingRuleExemptionUpdateData) async throws(Datadog.Failure) -> Datadog.TagIndexingRuleExemptionResponse {
        try await self.contract.v2.metrics.tagIndexingRuleExemptions.replace(metricName: self.metricName, DatadogContracts14.V2.Metrics.TagIndexingRuleExemptions.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.metrics.tagIndexingRuleExemptions.delete(metricName: self.metricName) }
}
