public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_21
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsIntegrationInferenceResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Datadog.LLMObsInferenceMessage]
        public var modelId: String
        public var response: Datadog.LLMObsInferenceRunResult
        public var anthropicMetadata: Datadog.LLMObsAnthropicMetadata?
        public var azureOpenaiMetadata: Datadog.LLMObsAzureOpenAIMetadata?
        public var bedrockMetadata: Datadog.LLMObsBedrockMetadata?
        public var errorResponse: Datadog.LLMObsInferenceErrorResponse?
        public var frequencyPenalty: Double?
        public var jsonSchema: String?
        public var maxCompletionTokens: Int64?
        public var maxTokens: Int64?
        public var openaiMetadata: Datadog.LLMObsOpenAIMetadata?
        public var presencePenalty: Double?
        public var temperature: Double?
        public var tools: [Datadog.LLMObsInferenceTool]?
        public var topK: Int64?
        public var topP: Double?
        public var vertexAiMetadata: Datadog.LLMObsVertexAIMetadata?

        public init(
            messages: [Datadog.LLMObsInferenceMessage],
            modelId: String,
            response: Datadog.LLMObsInferenceRunResult,
            anthropicMetadata: Datadog.LLMObsAnthropicMetadata? = nil,
            azureOpenaiMetadata: Datadog.LLMObsAzureOpenAIMetadata? = nil,
            bedrockMetadata: Datadog.LLMObsBedrockMetadata? = nil,
            errorResponse: Datadog.LLMObsInferenceErrorResponse? = nil,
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
        ) {
            self.messages = messages
            self.modelId = modelId
            self.response = response
            self.anthropicMetadata = anthropicMetadata
            self.azureOpenaiMetadata = azureOpenaiMetadata
            self.bedrockMetadata = bedrockMetadata
            self.errorResponse = errorResponse
            self.frequencyPenalty = frequencyPenalty
            self.jsonSchema = jsonSchema
            self.maxCompletionTokens = maxCompletionTokens
            self.maxTokens = maxTokens
            self.openaiMetadata = openaiMetadata
            self.presencePenalty = presencePenalty
            self.temperature = temperature
            self.tools = tools
            self.topK = topK
            self.topP = topP
            self.vertexAiMetadata = vertexAiMetadata
        }
    }
}
