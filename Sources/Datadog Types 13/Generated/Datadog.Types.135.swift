import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelInferenceIntegrationDataflowsRequest: Hashable, Sendable, JSON.Coded {
        @Named("openai-llm-completions")
        public var openaiLlmCompletions: Datadog.OpenAIModelInferenceLLMCompletionsIntegrationDataflowRequest?
        @Named("openai-project-cloud-cost-data")
        public var openaiProjectCloudCostData: Datadog.OpenAIModelInferenceProjectCloudCostDataIntegrationDataflowRequest?

        public init(
            openaiLlmCompletions: Datadog.OpenAIModelInferenceLLMCompletionsIntegrationDataflowRequest? = nil,
            openaiProjectCloudCostData: Datadog.OpenAIModelInferenceProjectCloudCostDataIntegrationDataflowRequest? = nil
        ) {
            self.openaiLlmCompletions = openaiLlmCompletions
            self.openaiProjectCloudCostData = openaiProjectCloudCostData
        }
    }
}
