public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeCloudCostMetricsIntegrationDataflowSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var queryTags: String?

        public init(queryTags: String? = nil) {
            self.queryTags = queryTags
        }
    }
}
