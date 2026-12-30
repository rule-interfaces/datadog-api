import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeAccountUsageMetricsIntegrationDataflowSettingsResponse: Hashable, Sendable, JSON.Coded {
        @Named("account_usage_metrics_aggregate_last_24h")
        public var accountUsageMetricsAggregateLast24H: Bool?

        public init(accountUsageMetricsAggregateLast24H: Bool? = nil) {
            self.accountUsageMetricsAggregateLast24H = accountUsageMetricsAggregateLast24H
        }
    }
}
