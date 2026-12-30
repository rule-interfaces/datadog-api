public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21

extension Datadog.Path.V2.LlmObs.V1 {
    public struct Prompts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var prompts: Datadog.Path.V2.LlmObs.V1.Prompts { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.Prompts {
    public func list(filterPromptId: String? = nil) async throws(Datadog.Failure) -> Datadog.LLMObsPromptsResponse {
        try await self.contract.v2.llmObs.v1.prompts.list(DatadogContracts13.V2.LlmObs.V1.Prompts.Request.ListQuery(filterPromptId: filterPromptId))
    }

    public func create(data: Datadog.LLMObsCreatePromptData) async throws(Datadog.Failure) -> Datadog.LLMObsCreatePromptResponse {
        try await self.contract.v2.llmObs.v1.prompts.create(DatadogContracts13.V2.LlmObs.V1.Prompts.Request.Create(data: data))
    }
}
