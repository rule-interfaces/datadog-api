public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeTaskHistoryLogsIntegrationDataflowResponse: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var settings: Datadog.SnowflakeTaskHistoryLogsIntegrationDataflowSettingsResponse?

        public init(enabled: Bool? = nil, settings: Datadog.SnowflakeTaskHistoryLogsIntegrationDataflowSettingsResponse? = nil) {
            self.enabled = enabled
            self.settings = settings
        }
    }
}
