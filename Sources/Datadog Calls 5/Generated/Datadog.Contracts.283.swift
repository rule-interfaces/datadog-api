public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_18
public import Datadog_Types_23

extension Datadog.Path.V2.Metric {
    public struct Tags: Sendable {
        package let contract: DatadogContracts.API
        package let metricName: String
    }
}

extension Datadog.Path.V2.Metric {
    public var tags: Datadog.Path.V2.Metric.Tags { .init(contract: contract, metricName: metricName) }
}

extension Datadog.Path.V2.Metric.Tags {
    public func list() async throws(Datadog.Failure) -> Datadog.MetricTagConfigurationResponse { try await self.contract.v2.metrics.tags.list(metricName: self.metricName) }

    public func create(data: Datadog.MetricTagConfigurationCreateData) async throws(Datadog.Failure) -> Datadog.MetricTagConfigurationResponse {
        try await self.contract.v2.metrics.tags.create(metricName: self.metricName, DatadogContracts14.V2.Metrics.Tags.Request.Create(data: data))
    }

    public func update(data: Datadog.MetricTagConfigurationUpdateData) async throws(Datadog.Failure) -> Datadog.MetricTagConfigurationResponse {
        try await self.contract.v2.metrics.tags.update(metricName: self.metricName, DatadogContracts14.V2.Metrics.Tags.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.metrics.tags.delete(metricName: self.metricName) }
}
