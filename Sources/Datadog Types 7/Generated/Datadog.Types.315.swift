public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeDataObservabilityQualityMonitoringIntegrationDataflowSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var doTableCrawlerCron: String?
        public var syncSnowflakeSystemDatabase: Bool?

        public init(doTableCrawlerCron: String? = nil, syncSnowflakeSystemDatabase: Bool? = nil) {
            self.doTableCrawlerCron = doTableCrawlerCron
            self.syncSnowflakeSystemDatabase = syncSnowflakeSystemDatabase
        }
    }
}
