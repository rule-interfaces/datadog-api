public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12
public import Datadog_Types_21

extension Datadog.Path.V2.LlmObs.V1 {
    public struct Experiment: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public func experiment(_ experimentId: String) -> Datadog.Path.V2.LlmObs.V1.Experiment { .init(contract: contract, experimentId: experimentId) }
}

extension Datadog.Path.V2.LlmObs.V1.Experiment {
    public func update(data: Datadog.LLMObsExperimentUpdateDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentResponse {
        try await self.contract.v2.llmObs.v1.experiments.update(experimentId: self.experimentId, DatadogContracts13.V2.LlmObs.V1.Experiments.Request.Update(data: data))
    }
}
