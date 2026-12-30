public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_17
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.LlmObs.V1.Experimentation {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1.Experimentation {
    public var search: Datadog.Path.V2.LlmObs.V1.Experimentation.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.Experimentation.Search {
    public func callAsFunction(data: Datadog.LLMObsExperimentationSearchDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentationSearchResponse {
        try await self.contract.v2.llmObs.v1.experimentation.search(DatadogContracts13.V2.LlmObs.V1.Experimentation.Search.RequestValues.CallAsFunction(data: data)).body
    }

    public func reply(data: Datadog.LLMObsExperimentationSearchDataRequest) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.LLMObsExperimentationSearchResponse> {
        try await self.contract.v2.llmObs.v1.experimentation.search(DatadogContracts13.V2.LlmObs.V1.Experimentation.Search.RequestValues.CallAsFunction(data: data))
    }
}
