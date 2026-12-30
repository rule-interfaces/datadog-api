import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsIntegrationDataflowsRequest: Hashable, Sendable, JSON.Coded {
        @Named("anthropic-cloud-cost-metrics")
        public var anthropicCloudCostMetrics: Datadog.AnthropicUsageAndCostsCloudCostMetricsIntegrationDataflowRequest?

        public init(anthropicCloudCostMetrics: Datadog.AnthropicUsageAndCostsCloudCostMetricsIntegrationDataflowRequest? = nil) {
            self.anthropicCloudCostMetrics = anthropicCloudCostMetrics
        }
    }
}
