public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiment.MetricGroups {
    public struct MetricCollection: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let metricCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiment.MetricGroups {
    public func metricCollection(_ metricCollectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Experiment.MetricGroups.MetricCollection {
        .init(contract: contract, experimentId: experimentId, metricCollectionId: metricCollectionId)
    }
}

extension Datadog.Path.V2.Experiment.MetricGroups.MetricCollection {
    public func update() async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentMetricGroupMutationV2 {
        try await self.contract.v2.experiments.metricGroups.fromCollection.update(experimentId: self.experimentId, metricCollectionId: self.metricCollectionId)
    }
}
