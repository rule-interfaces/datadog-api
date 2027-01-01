public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_3
public import Datadog_Types_17
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiment {
    public struct MetricGroup: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let metricGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiment {
    public func metricGroup(_ metricGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Experiment.MetricGroup {
        .init(contract: contract, experimentId: experimentId, metricGroupId: metricGroupId)
    }
}

extension Datadog.Path.V2.Experiment.MetricGroup {
    public func update(data: Datadog.ExperimentsPatchExperimentMetricGroupV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentMetricGroupMutationV2 {
        try await self.contract.v2.experiments.metricGroups.update(
            experimentId: self.experimentId,
            metricGroupId: self.metricGroupId,
            DatadogContracts3.V2.Experiments.MetricGroups.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.experiments.metricGroups.delete(experimentId: self.experimentId, metricGroupId: self.metricGroupId) }
}
