import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICodexIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("openai-codex-dora")
        public var openaiCodexDora: Datadog.OpenAICodexDoraIntegrationDataflowResponse?
        @Named("openai-codex-metrics")
        public var openaiCodexMetrics: Datadog.OpenAICodexMetricsIntegrationDataflowResponse?
        @Named("openai-codex-turn-metrics")
        public var openaiCodexTurnMetrics: Datadog.OpenAICodexTurnMetricsIntegrationDataflowResponse?

        public init(
            openaiCodexDora: Datadog.OpenAICodexDoraIntegrationDataflowResponse? = nil,
            openaiCodexMetrics: Datadog.OpenAICodexMetricsIntegrationDataflowResponse? = nil,
            openaiCodexTurnMetrics: Datadog.OpenAICodexTurnMetricsIntegrationDataflowResponse? = nil
        ) {
            self.openaiCodexDora = openaiCodexDora
            self.openaiCodexMetrics = openaiCodexMetrics
            self.openaiCodexTurnMetrics = openaiCodexTurnMetrics
        }
    }
}
