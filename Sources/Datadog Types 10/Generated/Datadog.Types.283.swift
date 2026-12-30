public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksCloudCostMetricsIntegrationDataflowResponse: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var settings: Datadog.DatabricksCloudCostMetricsIntegrationDataflowSettingsResponse?

        public init(enabled: Bool? = nil, settings: Datadog.DatabricksCloudCostMetricsIntegrationDataflowSettingsResponse? = nil) {
            self.enabled = enabled
            self.settings = settings
        }
    }
}
