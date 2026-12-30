import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("openai-cloud-cost-data")
        public var openaiCloudCostData: Datadog.OpenAIUsageAndCostsCloudCostDataIntegrationDataflowResponse?
        @Named("openai-usage-metrics")
        public var openaiUsageMetrics: Datadog.OpenAIUsageAndCostsUsageMetricsIntegrationDataflowResponse?

        public init(
            openaiCloudCostData: Datadog.OpenAIUsageAndCostsCloudCostDataIntegrationDataflowResponse? = nil,
            openaiUsageMetrics: Datadog.OpenAIUsageAndCostsUsageMetricsIntegrationDataflowResponse? = nil
        ) {
            self.openaiCloudCostData = openaiCloudCostData
            self.openaiUsageMetrics = openaiUsageMetrics
        }
    }
}
