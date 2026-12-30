public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12
public import Datadog_Types_21
public import Datadog_Types_23
public import Datadog_Types_4

extension Datadog.Path.V2.LlmObs.V1 {
    public struct IntegrationAccount: Sendable {
        package let contract: DatadogContracts.API
        package let integration: String
        package let accountId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public func integrationAccount(_ integration: String, _ accountId: String) -> Datadog.Path.V2.LlmObs.V1.IntegrationAccount {
        .init(contract: contract, integration: integration, accountId: accountId)
    }
}

extension Datadog.Path.V2.LlmObs.V1.IntegrationAccount {
    public func inference(
        messages: [Datadog.LLMObsInferenceMessage],
        modelId: String,
        anthropicMetadata: Datadog.LLMObsAnthropicMetadata? = nil,
        azureOpenaiMetadata: Datadog.LLMObsAzureOpenAIMetadata? = nil,
        bedrockMetadata: Datadog.LLMObsBedrockMetadata? = nil,
        frequencyPenalty: Double? = nil,
        jsonSchema: String? = nil,
        maxCompletionTokens: Int64? = nil,
        maxTokens: Int64? = nil,
        openaiMetadata: Datadog.LLMObsOpenAIMetadata? = nil,
        presencePenalty: Double? = nil,
        temperature: Double? = nil,
        tools: [Datadog.LLMObsInferenceTool]? = nil,
        topK: Int64? = nil,
        topP: Double? = nil,
        vertexAiMetadata: Datadog.LLMObsVertexAIMetadata? = nil
    ) async throws(Datadog.Failure) -> Datadog.LLMObsIntegrationInferenceResponse {
        try await self.contract.v2.llmObs.v1.integrations.inference(
            integration: self.integration,
            accountId: self.accountId,
            DatadogContracts13.V2.LlmObs.V1.Integrations.Request.Inference(
                messages: messages,
                modelId: modelId,
                anthropicMetadata: anthropicMetadata,
                azureOpenaiMetadata: azureOpenaiMetadata,
                bedrockMetadata: bedrockMetadata,
                frequencyPenalty: frequencyPenalty,
                jsonSchema: jsonSchema,
                maxCompletionTokens: maxCompletionTokens,
                maxTokens: maxTokens,
                openaiMetadata: openaiMetadata,
                presencePenalty: presencePenalty,
                temperature: temperature,
                tools: tools,
                topK: topK,
                topP: topP,
                vertexAiMetadata: vertexAiMetadata
            )
        )
    }
}
