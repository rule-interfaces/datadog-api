public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_16
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiment {
    public struct MetricGroups: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiment {
    public var metricGroups: Datadog.Path.V2.Experiment.MetricGroups { .init(contract: contract, experimentId: experimentId) }
}

extension Datadog.Path.V2.Experiment.MetricGroups {
    public func list() async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentMetricGroupV2DTOArray {
        try await self.contract.v2.experiments.metricGroups.list(experimentId: self.experimentId)
    }

    public func create(data: Datadog.ExperimentsCreateExperimentMetricGroupV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentMetricGroupMutationV2 {
        try await self.contract.v2.experiments.metricGroups.create(experimentId: self.experimentId, DatadogContracts8.V2.Experiments.MetricGroups.Request.Create(data: data))
    }
}
