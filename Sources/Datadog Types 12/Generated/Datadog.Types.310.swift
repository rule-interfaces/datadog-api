public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionDataQualityPlatformSettings: Hashable, Sendable, JSON.Coded {
        public var snowflake: Datadog.MonitorFormulaAndFunctionDataQualitySnowflakeSettings?

        public init(snowflake: Datadog.MonitorFormulaAndFunctionDataQualitySnowflakeSettings? = nil) {
            self.snowflake = snowflake
        }
    }
}
