public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21

extension Datadog.Path.V2.LlmObs.V1.Prompt {
    public struct Versions: Sendable {
        package let contract: DatadogContracts.API
        package let promptId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1.Prompt {
    public var versions: Datadog.Path.V2.LlmObs.V1.Prompt.Versions { .init(contract: contract, promptId: promptId) }
}

extension Datadog.Path.V2.LlmObs.V1.Prompt.Versions {
    public func list() async throws(Datadog.Failure) -> Datadog.LLMObsPromptVersionsResponse { try await self.contract.v2.llmObs.v1.prompts.versions.list(promptId: self.promptId) }

    public func create(data: Datadog.LLMObsCreatePromptVersionData) async throws(Datadog.Failure) -> Datadog.LLMObsPromptVersionResponse {
        try await self.contract.v2.llmObs.v1.prompts.versions.create(promptId: self.promptId, DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Request.Create(data: data))
    }
}
