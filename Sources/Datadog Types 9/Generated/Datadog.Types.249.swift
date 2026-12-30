public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsDailyUsageDoraMetricsIntegrationDataflowResponse: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var status: Datadog.IntegrationAccountDataflowStatus?

        public init(enabled: Bool? = nil, status: Datadog.IntegrationAccountDataflowStatus? = nil) {
            self.enabled = enabled
            self.status = status
        }
    }
}
