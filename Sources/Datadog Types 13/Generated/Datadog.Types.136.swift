import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationDataflowsRequest: Hashable, Sendable, JSON.Coded {
        @Named("openai-cloud-cost-data")
        public var openaiCloudCostData: Datadog.OpenAIUsageAndCostsCloudCostDataIntegrationDataflowRequest?

        public init(openaiCloudCostData: Datadog.OpenAIUsageAndCostsCloudCostDataIntegrationDataflowRequest? = nil) {
            self.openaiCloudCostData = openaiCloudCostData
        }
    }
}
