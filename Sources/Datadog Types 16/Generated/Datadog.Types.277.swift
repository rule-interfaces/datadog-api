import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("anthropic-cloud-cost-metrics")
        public var anthropicCloudCostMetrics: Datadog.AnthropicUsageAndCostsCloudCostMetricsIntegrationDataflowResponse?
        @Named("anthropic-usage-metrics")
        public var anthropicUsageMetrics: Datadog.AnthropicUsageAndCostsUsageMetricsIntegrationDataflowResponse?
        @Named("claude-daily-usage-dora-metrics")
        public var claudeDailyUsageDoraMetrics: Datadog.AnthropicUsageAndCostsDailyUsageDoraMetricsIntegrationDataflowResponse?

        public init(
            anthropicCloudCostMetrics: Datadog.AnthropicUsageAndCostsCloudCostMetricsIntegrationDataflowResponse? = nil,
            anthropicUsageMetrics: Datadog.AnthropicUsageAndCostsUsageMetricsIntegrationDataflowResponse? = nil,
            claudeDailyUsageDoraMetrics: Datadog.AnthropicUsageAndCostsDailyUsageDoraMetricsIntegrationDataflowResponse? = nil
        ) {
            self.anthropicCloudCostMetrics = anthropicCloudCostMetrics
            self.anthropicUsageMetrics = anthropicUsageMetrics
            self.claudeDailyUsageDoraMetrics = claudeDailyUsageDoraMetrics
        }
    }
}
