public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.LlmObs.V2.Experiment {
    public struct Events: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: String
    }
}

extension Datadog.Path.V2.LlmObs.V2.Experiment {
    public var events: Datadog.Path.V2.LlmObs.V2.Experiment.Events { .init(contract: contract, experimentId: experimentId) }
}

extension Datadog.Path.V2.LlmObs.V2.Experiment.Events {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Datadog.Failure) -> Datadog.LLMObsExperimentEventsV2Response { try await self.contract.v2.llmObs.v2.experiments.events.list(experimentId: self.experimentId) }
}
