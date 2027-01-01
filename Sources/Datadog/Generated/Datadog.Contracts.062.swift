public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_3
public import Datadog_Types_16
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiment {
    public struct AnalysisPlan: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiment {
    public var analysisPlan: Datadog.Path.V2.Experiment.AnalysisPlan { .init(contract: contract, experimentId: experimentId) }
}

extension Datadog.Path.V2.Experiment.AnalysisPlan {
    public func get() async throws(Datadog.Failure) -> Datadog.ExperimentsAnalysisPlanV2DTO { try await self.contract.v2.experiments.analysisPlan.get(experimentId: self.experimentId) }

    public func update(data: Datadog.ExperimentsAnalysisPlanWriteV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsAnalysisPlanV2MutationResponse {
        try await self.contract.v2.experiments.analysisPlan.update(experimentId: self.experimentId, DatadogContracts3.V2.Experiments.AnalysisPlan.Request.Update(data: data))
    }
}
