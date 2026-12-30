public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_17
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments {
    public struct MetricCollection: Sendable {
        package let contract: DatadogContracts.API
        package let metricCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments {
    public func metricCollection(_ metricCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Experiments.MetricCollection {
        .init(contract: contract, metricCollectionId: metricCollectionId)
    }
}

extension Datadog.Path.V2.Experiments.MetricCollection {
    public func get() async throws(Datadog.Failure) -> Datadog.ExperimentsMetricCollectionV2DTO {
        try await self.contract.v2.experiments.metricCollections.get(metricCollectionId: self.metricCollectionId)
    }

    public func update(data: Datadog.ExperimentsPatchMetricCollectionV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsMetricCollectionV2DTO {
        try await self.contract.v2.experiments.metricCollections.update(metricCollectionId: self.metricCollectionId, DatadogContracts8.V2.Experiments.MetricCollections.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.experiments.metricCollections.delete(metricCollectionId: self.metricCollectionId) }
}
