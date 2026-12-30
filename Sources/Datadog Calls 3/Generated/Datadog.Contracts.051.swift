public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.LlmObs.V1 {
    public struct Prompt: Sendable {
        package let contract: DatadogContracts.API
        package let promptId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public func prompt(_ promptId: String) -> Datadog.Path.V2.LlmObs.V1.Prompt { .init(contract: contract, promptId: promptId) }
}

extension Datadog.Path.V2.LlmObs.V1.Prompt {
    public func get(label: String? = nil) async throws(Datadog.Failure) -> Datadog.LLMObsPromptSDKResponse {
        try await self.contract.v2.llmObs.v1.prompts.get(promptId: self.promptId, DatadogContracts13.V2.LlmObs.V1.Prompts.Request.GetQuery(label: label))
    }

    public func update(data: Datadog.LLMObsUpdatePromptData) async throws(Datadog.Failure) -> Datadog.LLMObsPromptResponse {
        try await self.contract.v2.llmObs.v1.prompts.update(promptId: self.promptId, DatadogContracts13.V2.LlmObs.V1.Prompts.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) -> Datadog.LLMObsDeletedPromptResponse { try await self.contract.v2.llmObs.v1.prompts.delete(promptId: self.promptId) }
}
