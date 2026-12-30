public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_23
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments {
    public struct Metric: Sendable {
        package let contract: DatadogContracts.API
        package let metricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments {
    public func metric(_ metricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Experiments.Metric { .init(contract: contract, metricId: metricId) }
}

extension Datadog.Path.V2.Experiments.Metric {
    public func get(include: [String]? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricV2DTO {
        try await self.contract.v2.experiments.metrics.get(metricId: self.metricId, DatadogContracts8.V2.Experiments.Metrics.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.ExperimentsUpdateMetricV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricV2DTO {
        try await self.contract.v2.experiments.metrics.update(metricId: self.metricId, DatadogContracts8.V2.Experiments.Metrics.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.experiments.metrics.delete(metricId: self.metricId) }
}
