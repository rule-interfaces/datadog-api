public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_21
public import Datadog_Types_23
public import Datadog_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts13.V2.LlmObs.V1.Integrations.Accounts { get }
            var models: DatadogContracts13.V2.LlmObs.V1.Integrations.Models { get }
            func inference(
                integration: String,
                accountId: String,
                _ request: DatadogContracts13.V2.LlmObs.V1.Integrations.Request.Inference
            ) async throws(Datadog.Failure) -> Datadog.LLMObsIntegrationInferenceResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Integrations: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Integrations.Inference: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/integrations"
        \.integration
        \.accountId
        "inference"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Integrations.Request.Inference.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Integrations {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.Integrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inference: Hashable, Sendable, JSON.Coded {
        public var messages: [Datadog.LLMObsInferenceMessage]
        public var modelId: String
        public var anthropicMetadata: Datadog.LLMObsAnthropicMetadata?
        public var azureOpenaiMetadata: Datadog.LLMObsAzureOpenAIMetadata?
        public var bedrockMetadata: Datadog.LLMObsBedrockMetadata?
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
        ) {
            self.messages = messages
            self.modelId = modelId
            self.anthropicMetadata = anthropicMetadata
            self.azureOpenaiMetadata = azureOpenaiMetadata
            self.bedrockMetadata = bedrockMetadata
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
