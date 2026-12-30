public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_17
public import Datadog_Types_24

extension Datadog.Path.V2.LlmObs.V1.Spans.Events {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1.Spans.Events {
    public var search: Datadog.Path.V2.LlmObs.V1.Spans.Events.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.Spans.Events.Search {
    public func callAsFunction(data: Datadog.LLMObsSearchSpansRequestData) async throws(Datadog.Failure) -> Datadog.LLMObsSpansResponse {
        try await self.contract.v2.llmObs.v1.spans.events.search(DatadogContracts13.V2.LlmObs.V1.Spans.Events.Search.RequestValues.CallAsFunction(data: data))
    }
}
