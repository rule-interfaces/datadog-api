public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_24

extension Datadog.Path.V2.LlmObs.V1.Experiment {
    public struct Events: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1.Experiment {
    public var events: Datadog.Path.V2.LlmObs.V1.Experiment.Events { .init(contract: contract, experimentId: experimentId) }
}

extension Datadog.Path.V2.LlmObs.V1.Experiment.Events {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Datadog.Failure) -> Datadog.LLMObsExperimentSpansResponse { try await self.contract.v2.llmObs.v1.experiments.events.list(experimentId: self.experimentId) }

    public func create(data: Datadog.LLMObsExperimentEventsDataRequest) async throws(Datadog.Failure) {
        try await self.contract.v2.llmObs.v1.experiments.events.create(experimentId: self.experimentId, DatadogContracts13.V2.LlmObs.V1.Experiments.Events.Request.Create(data: data))
    }
}
