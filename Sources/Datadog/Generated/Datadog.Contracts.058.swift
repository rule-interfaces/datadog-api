public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_3
public import Datadog_Types_11
public import Datadog_Types_24
public import Datadog_Types_3
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct Experiment: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func experiment(_ experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Experiment { .init(contract: contract, experimentId: experimentId) }
}

extension Datadog.Path.V2.Experiment {
    public func get() async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentV2DTO { try await self.contract.v2.experiments.get(experimentId: self.experimentId) }

    public func update(data: Datadog.ExperimentsPatchExperimentV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsPatchExperimentV2Response {
        try await self.contract.v2.experiments.update(experimentId: self.experimentId, DatadogContracts3.V2.Experiments.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.experiments.delete(experimentId: self.experimentId) }

    public func cancel(data: Datadog.ExperimentsCancelExperimentV2RequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.experiments.cancel(experimentId: self.experimentId, DatadogContracts3.V2.Experiments.Request.Cancel(data: data))
    }

    public func conclude(data: Datadog.ExperimentsConcludeExperimentV2RequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.experiments.conclude(experimentId: self.experimentId, DatadogContracts3.V2.Experiments.Request.Conclude(data: data))
    }

    public func start(data: Datadog.ExperimentsStartExperimentV2RequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.experiments.start(experimentId: self.experimentId, DatadogContracts3.V2.Experiments.Request.Start(data: data))
    }
}
