import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICodexIntegrationDataflowsRequest: Hashable, Sendable, JSON.Coded {
        @Named("openai-codex-dora")
        public var openaiCodexDora: Datadog.OpenAICodexDoraIntegrationDataflowRequest?
        @Named("openai-codex-turn-metrics")
        public var openaiCodexTurnMetrics: Datadog.OpenAICodexTurnMetricsIntegrationDataflowRequest?

        public init(openaiCodexDora: Datadog.OpenAICodexDoraIntegrationDataflowRequest? = nil, openaiCodexTurnMetrics: Datadog.OpenAICodexTurnMetricsIntegrationDataflowRequest? = nil) {
            self.openaiCodexDora = openaiCodexDora
            self.openaiCodexTurnMetrics = openaiCodexTurnMetrics
        }
    }
}
