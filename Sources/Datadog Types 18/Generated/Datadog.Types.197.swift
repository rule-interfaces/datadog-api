import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelInferenceIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("openai-llm-completions")
        public var openaiLlmCompletions: Datadog.OpenAIModelInferenceLLMCompletionsIntegrationDataflowResponse?
        @Named("openai-project-cloud-cost-data")
        public var openaiProjectCloudCostData: Datadog.OpenAIModelInferenceProjectCloudCostDataIntegrationDataflowResponse?

        public init(
            openaiLlmCompletions: Datadog.OpenAIModelInferenceLLMCompletionsIntegrationDataflowResponse? = nil,
            openaiProjectCloudCostData: Datadog.OpenAIModelInferenceProjectCloudCostDataIntegrationDataflowResponse? = nil
        ) {
            self.openaiLlmCompletions = openaiLlmCompletions
            self.openaiProjectCloudCostData = openaiProjectCloudCostData
        }
    }
}
