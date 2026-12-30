public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.LlmObs.V3.Experiment {
    public struct Events: Sendable {
        package let contract: DatadogContracts.API
        package let experimentId: String
    }
}

extension Datadog.Path.V2.LlmObs.V3.Experiment {
    public var events: Datadog.Path.V2.LlmObs.V3.Experiment.Events { .init(contract: contract, experimentId: experimentId) }
}

extension Datadog.Path.V2.LlmObs.V3.Experiment.Events {
    public func list(pageLimit: Int64? = nil, pageCursor: String? = nil) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentEventsV2Response {
        try await self.contract.v2.llmObs.v3.experiments.events.list(
            experimentId: self.experimentId,
            DatadogContracts13.V2.LlmObs.V3.Experiments.Events.Request.ListQuery(pageLimit: pageLimit, pageCursor: pageCursor)
        )
    }
}
