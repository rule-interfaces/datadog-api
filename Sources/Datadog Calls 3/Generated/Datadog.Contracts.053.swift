public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12

extension Datadog.Path.V2.LlmObs.V1.Prompt {
    public struct Version: Sendable {
        package let contract: DatadogContracts.API
        package let promptId: String
        package let version: Int64
    }
}

extension Datadog.Path.V2.LlmObs.V1.Prompt {
    public func version(_ version: Int64) -> Datadog.Path.V2.LlmObs.V1.Prompt.Version { .init(contract: contract, promptId: promptId, version: version) }
}

extension Datadog.Path.V2.LlmObs.V1.Prompt.Version {
    public func get() async throws(Datadog.Failure) -> Datadog.LLMObsPromptVersionResponse {
        try await self.contract.v2.llmObs.v1.prompts.versions.get(promptId: self.promptId, version: self.version)
    }

    public func update(data: Datadog.LLMObsUpdatePromptVersionData) async throws(Datadog.Failure) -> Datadog.LLMObsPromptVersionResponse {
        try await self.contract.v2.llmObs.v1.prompts.versions.update(promptId: self.promptId, version: self.version, DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Request.Update(data: data))
    }
}
