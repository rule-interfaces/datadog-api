public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_17
public import Datadog_Types_24

extension Datadog.Path.V2.LlmObs.V1.Experimentation {
    public struct SimpleSearch: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1.Experimentation {
    public var simpleSearch: Datadog.Path.V2.LlmObs.V1.Experimentation.SimpleSearch { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.Experimentation.SimpleSearch {
    public func callAsFunction(data: Datadog.LLMObsExperimentationSimpleSearchDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentationSimpleSearchResponse {
        try await self.contract.v2.llmObs.v1.experimentation.simpleSearch(DatadogContracts13.V2.LlmObs.V1.Experimentation.SimpleSearch.RequestValues.CallAsFunction(data: data))
    }
}
