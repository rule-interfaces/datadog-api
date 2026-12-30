public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeSecurityLogsIntegrationDataflowSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var securityLogsIntervalMin: Int64?

        public init(securityLogsIntervalMin: Int64? = nil) {
            self.securityLogsIntervalMin = securityLogsIntervalMin
        }
    }
}
