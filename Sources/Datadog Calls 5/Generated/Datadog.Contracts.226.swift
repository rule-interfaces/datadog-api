public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_11
public import Datadog_Types_17
public import Datadog_Types_3
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiment {
    public struct Holdouts: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiment {
    public var holdouts: Datadog.Path.V2.Experiment.Holdouts { .init(contract: contract, experimentId: experimentId) }
}

extension Datadog.Path.V2.Experiment.Holdouts {
    public func list() async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentHoldoutV2DTOArray { try await self.contract.v2.experiments.holdouts.list(experimentId: self.experimentId) }

    public func create(data: Datadog.ExperimentsAttachExperimentHoldoutV2RequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.experiments.holdouts.create(experimentId: self.experimentId, DatadogContracts8.V2.Experiments.Holdouts.Request.CreateExperimentId(data: data))
    }

    public func replace(data: Datadog.ExperimentsUpdateExperimentHoldoutOrderV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentHoldoutV2DTOArray {
        try await self.contract.v2.experiments.holdouts.replace(experimentId: self.experimentId, DatadogContracts8.V2.Experiments.Holdouts.Request.Replace(data: data))
    }
}
